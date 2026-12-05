Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464447;
	b=mv3Xh0MDzWyQ6NNcOh/MIdSjWRweg0vL+DYmTiKe06H14548tKXsVk/RhFJFC+hVgIC+
	 u6Mb50oVc/uZhbI5LfZ/kWXaOk0Tu0PR/OF48IKu83KCMPrnK1DfdPCBk75cotGYa6Jjg
	 3bODeif9IFv4XnL/dXvaulfp5Q5MKlyMUJAVX5h0Sqa5z1PsvtfIULSyvidOeX5FziVn1
	 3cyl1TwqSQ5YdBaTndqhxtsfdd30JoBMgeaEcMooJPJe3xYlnl0aoKw85BgAje3o6EFcX
	 wVLndxA5mgHJM5rFa2bvqVBEYBxwdBos/9d7Ktt0BQSHqtT1cryoKD24byOxEREWIUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464447;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Sqg3PDLenIbvpZ1ch6Mjh6PH2WSc5mpyZ3QBBRVx3UY=;
	b=KG5W+RTBmtVjrXMCCsdmoQB27PLPzMDcfqLvtpUKx7b76bSSLjrSdF1IF129q1+SE6Dq
	 POremkxo9oPm4JyhoGIVZy9DtetsFV9OQlHec4XRZht5+WqkjN9ZM5oYxEqgwPsNaGYKt
	 wVElB/flsNbq6nYL4S77eX1oRtnVoQrhmk5RGr5A0MN9jVJcmBl/s/keDFsYuNIdIIye8
	 ykx913AKaOV5vg89e9L3KlUw4M1aMIj8PfIrW50heGyXUz7mnDFtNhXfKSiQwpdmp54HC
	 6VpoWd1Fdwm2w9EXMDmsHDGmnLd0uVmiW8VDERgW3iUY8l8vC6G5qxCYrI3qUWQ56Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=V9J9ggLB;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51704606A330
	for <dwarves@vger.kernel.org>; Sat,  5 Dec 2026 09:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51704606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=V9J9ggLB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796464442; x=1796723642;
	bh=Sqg3PDLenIbvpZ1ch6Mjh6PH2WSc5mpyZ3QBBRVx3UY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=V9J9ggLBOPUCFUIAa1BsfKEhaRN3TYhwJ1DnI4IbWS5zDeSRFxn/nPCgEwKlZc8qK
	 W+6VPYYlOpBkno5E4mgqFCBGRYsz48Zd6dAyNupOS66/FtfjGHK14kWzMUHWRPHTrA
	 BO93drGrsr9geQ4WSehLg+RTHSwZAhi8cuzv4iSTi51PSqfRI74w+ZbiVy8tqyuSh7
	 e8Ekx3NN5sZsn93Ay8Km/HFP4t4DzwKSNpI/MFtHHUZg7sfOpVoDURRd8lavJ52qJS
	 gDulm3uho8OKfo/iFBmZWMVusSs4y/4QkYx5f4kPv+CABz64+7UxZns4bFTVY2QLQy
	 2N3nf7XEIyY/g==
Date: Sat, 05 Dec 2026 09:53:56 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
From: "Can H. Tartanoglu" <canhtart@protonmail.com>
Cc: "bpf@vger.kernel.org" <bpf@vger.kernel.org>, "ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net" <daniel@iogearbox.net>, "andrii@kernel.org" <andrii@kernel.org>, "eddyz87@gmail.com" <eddyz87@gmail.com>, "memxor@gmail.com" <memxor@gmail.com>, "martin.lau@linux.dev" <martin.lau@linux.dev>, "song@kernel.org" <song@kernel.org>, "yonghong.song@linux.dev" <yonghong.song@linux.dev>, "jolsa@kernel.org" <jolsa@kernel.org>, "emil@etsalapatis.com" <emil@etsalapatis.com>, "ihor.solodrai@linux.dev" <ihor.solodrai@linux.dev>, "alan.maguire@oracle.com" <alan.maguire@oracle.com>, "acme@kernel.org" <acme@kernel.org>, "jose.marchesi@oracle.com" <jose.marchesi@oracle.com>, "david.faust@oracle.com" <david.faust@oracle.com>, "nick.alcock@oracle.com" <nick.alcock@oracle.com>, "bruce.mcculloch@oracle.com" <bruce.mcculloch@oracle.com>, "nathan@kernel.org" <nathan@kernel.org>, "nsc@kernel.org" <nsc@kernel.org>, "linux-kbuild@vger.kernel.org" <linux-kbuild@vger.kernel.org>,
	"dwarves@vger.kernel.org" <dwarves@vger.kernel.org>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>
Subject: Re: RFC: vmlinux BTF from clang -gbtf, stock lld and a libbpf tool
Message-ID: <nhYdnyA2nZY_CJx5Ppa9t4dM765KHFQGsdWU9B-MOcU_dzpbOHpBLnQ2Tj8wbQA5mGXTkG73a-E9P9NzWNGbKggwa8y6aoXdpe_MLaVVVgY=@protonmail.com>
In-Reply-To: <DNCM4BUCOCJH.31LQ4X8EYDTH9@gmail.com>
References: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com> <DNCM4BUCOCJH.31LQ4X8EYDTH9@gmail.com>
Feedback-ID: 31132479:user:proton
X-Pm-Message-ID: dfd2b9d93d20808e3e76950139a845c76c9af0d3
X-Mailing-List: dwarves@vger.kernel.org
List-Id: <dwarves.vger.kernel.org>
List-Post: <mailto:dwarves@vger.kernel.org>
List-Help: <mailto:dwarves+help@vger.kernel.org>
List-Subscribe: <mailto:dwarves+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dwarves+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dwarves+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello, my email server has been acting up, I thought the previous email had=
n't gone out.

Will get back to you on the feedback


Sent from Proton Mail for Android.

-------- Original Message --------
On Saturday, 12/05/26 at 08:15 Alexei Starovoitov <alexei.starovoitov@gmail=
.com> wrote:
On Thu Dec 3, 2026 at 6:16 PM UTC, Can H. Tartanoglu wrote:
> Hi,
>
> Alexei asked in llvm/llvm-project#183915 [1][2] for native-vs-pahole

you got feedback before. ignored it and just resent the same wall of text..=
.
what do you expect?

