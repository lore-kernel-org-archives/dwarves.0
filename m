Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.187.191.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264513;
	b=jO472KmaLXjeGl0acfGgkRuOf3YKgnzAufyhKNrYQSWLyksnrt1xW0b7s5sigh9L6dvU
	 BHCs6huK1BDAoFzm3Cr4xV2tuwdEcjMzNA/q4mzJ8mAIk1rctld5rRMu6KbqLBXNL+8TF
	 GwHpORlpK/4XqhydFhTCBw+tbFXaJDwuORseO8X8NEZI5xPP8gk9vEmDZ8BUxocDHzdZF
	 ZekMSC0Z6ff4mOZSeyEfaqvg9omUo7OFDH+fbaFE9ty0w7VRDML20n/IR5yE19+1CmxHC
	 S/d9ywGCT4W4/adRB4ugzM/JGAPsUbflHyb5zvkAAVtf+N3wAeB4SzTvj497NAEqLKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264513;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Emacs:Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 X-DCC--Metrics;
	bh=LhP36PSUrehLX8FJXFMURkNz+2uZIahAYnBHpqLHO0U=;
	b=tNpSS/hujNKiT9YTy13VWfJaaUSBK1zBtM6K3+o0OcUtm46vCk2F00mNPvcdx3fMvS/y
	 0m2yAaD5uspsi/CODclrTtwwXKFP0KOI6ybtfIl/UIw/C45xn3GtmcU5w1xKA0LWr94DS
	 fY437QcGBLT7K6fy1Feu/Gpb4kMZCEeh5RFc0qn7Kljht3aaKdYkrbPAkGANCjBXdC/Z7
	 +AhfhgHzsELa+UiT5PBdaFO3HKlg51sVWZEZCq0zvGe42nq1v5+BAkN74Kp/8P6Zv/wk/
	 gDDcYpykMTjaqUJZE7KzFUSHwnHrWxdrDayhxXkp6ETpY6SnEW4KIiSVYu18Rxz4sgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=esperi.org.uk;
	spf=pass smtp.mailfrom=esperi.org.uk;
	arc=none smtp.remote-ip=81.187.191.129
Received: from mail.esperi.org.uk (icebox.esperi.org.uk [81.187.191.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9A5606A32E
	for <dwarves@vger.kernel.org>; Mon, 14 Dec 2026 16:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9A5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=esperi.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=esperi.org.uk
Received: from loom (nix@sidle.srvr.nix [192.168.14.8])
	by mail.esperi.org.uk (8.17.2/8.17.2) with ESMTPS id 6BEG8KKg004315
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 14 Dec 2026 16:08:21 GMT
From: Nick Alcock <nix@esperi.org.uk>
To: "Can H. Tartanoglu" <can@tartanoglu.com>
Cc: <bpf@vger.kernel.org>, "Jose E. Marchesi" <jemarch@gnu.org>,
        "David
 Faust" <david.faust@oss.qualcomm.com>,
        "Bruce McCulloch"
 <bruce.mcculloch64@gmail.com>,
        "Alexei Starovoitov" <ast@kernel.org>, <daniel@iogearbox.net>,
        <andrii@kernel.org>, <eddyz87@gmail.com>, <memxor@gmail.com>,
        <martin.lau@linux.dev>, <song@kernel.org>, <yonghong.song@linux.dev>,
        <jolsa@kernel.org>, <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
        <alan.maguire@oracle.com>, <acme@kernel.org>, <nathan@kernel.org>,
        <nsc@kernel.org>, <linux-kbuild@vger.kernel.org>,
        <dwarves@vger.kernel.org>, <llvm@lists.linux.dev>
Subject: Re: RFC: vmlinux BTF from clang -gbtf, stock lld and a libbpf tool
In-Reply-To: <20261213085513.64b2f4e61a8e@tartanoglu.com>
References: <20261121205803.b46d9bd1a88c@tartanoglu.com>
	<87fqwmspyg.fsf@gnu.org> <87ecc6fjvy.fsf@esperi.org.uk>
	<20261213085513.64b2f4e61a8e@tartanoglu.com>
Emacs: ed  ::  20-megaton hydrogen bomb : firecracker
Date: Mon, 14 Dec 2026 16:08:20 +0000
Message-ID: <87h5gfq1zf.fsf@esperi.org.uk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-DCC--Metrics: loom 1102; Body=23 Fuz1=23 Fuz2=23 rep=100%

On 13 Dec 2026, Can H. Tartanoglu said:

> On Fri, Nov 27, 2026 at 02:07:13PM +0000, Nick Alcock wrote:
>> the deduplicator also
>> avoids emitting forwards unless no concrate definition is visible, and
>> by the time it emits anything it's already seen everything there is to
>> see.)
>
> Nick, the e1000 case shows why it helps to keep the definition before
> we get to dedup. The old compiler emitted only a forward declaration for
> e1000_shadow_ram in e1000_hw.o, even though the definition was available
> in that translation unit. After dedup the pointer referred to e1000e's
> different struct of the same name.

Yeah -- that's not a problem the libctf deduplicator has, since it
always uses full structural equivalence when deduplicating: in the case
above, each TU had a distinct struct, and libctf's deduplicator would
not have unified them. (It only unifies a forward with some name with
same-named structs found in other TUs if all structs with that name
across the entire link have the same transitive definition, or are
forwards.)

> I've changed Clang [1] to retain pointee definitions by default on
> non-BPF ELF targets. BPF keeps its pruning default. On separate kernel
> compiles I now get full definitions for e1000_shadow_ram, ahci_cmd_hdr
> and vring_used. I haven't checked all 132 forward-only types from the
> original comparison [2] or rerun the kernel with this change.
> 
> When a translation unit really has only a forward declaration and two
> other units supply conflicting definitions, would you keep the forward
> unresolved or diagnose the ambiguity at merge time?

This is where the BTF concatenated-archive thing comes in handy. The
libctf deduplicator emits a forward in the shared parent and structs
with suitable definitions in each child TU (-> module) in which they are
in scope. (The kernel-side wrapper that calls it would scan for such
child dicts and complain about all types found in any of them, since all
such types are necessarily ambiguously defined, and the kernel doesn't
know what to do with them.)

> I'm keeping the compiler work separate from the kernel questions about
> post-optimization function signatures and final DATASEC offsets.

Sensible! Among other things, it's entirely plausible that some users
might want only the former, since the function signature stuff
(particularly if combined with Alan's inline stuff) might hugely expand
the BTF volume, so not everyone might want it.
