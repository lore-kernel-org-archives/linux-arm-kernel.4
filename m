Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE70606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p4F0Ig5t;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=hx9tu293;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pUWZ1+lE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Mime-Version:References:In-Reply-To:From:Subject:Cc:To:
	Message-Id:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YXG+rEJECb9Xzbn/FbPJCjB+BuMCqrCvS7np7I56aFs=; b=p4F0Ig5tQQDKHZbwKrp1Ko0nDR
	zBvOgXW0Jl9sWfhfbMd79olF5VoX9JeIA/XQYHFhF+JSDIgPmxYLifRt1dCDTcdENnLwn7h0lg4ro
	sZDGYHOTLw2PHrq3yHEl9DB1B7mMhCabtysm4+l1pq29s896pW08FL2LQ8d0bKZPLau3XqMm13ljm
	eApdVWDxunmGliL7wrGrH9J4dXr6i6UEgMlmh5jiTkl+EFuAGq9A8oIAOqnNaQzG6dPuex0+WGkhf
	AadkiaOf9qI0aGwGZNxRZfiulxSNlu79zRf2w40a+JxnW2ZggKBRAqj54r51s/3DcNGb6Qx0VEaqQ
	QLuJvnaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Nj-00000007jIh-2NmP;
	Mon, 14 Dec 2026 13:46:23 +0000
Received: from fout-a6-smtp.messagingengine.com ([103.168.172.149])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Ng-00000007jI7-2iAO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:46:22 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 9F712EC0301
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:46:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 08:46:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797255977;
	 x=1797342377; bh=YXG+rEJECb9Xzbn/FbPJCjB+BuMCqrCvS7np7I56aFs=; b=
	hx9tu2935t1rE7jKtwwwOD8HkzymmXgdJtCocnk2Ncix+HDE1QGAP6M0ajF0p/os
	v4+tBIOns3MoTXVoL+jZEpMJVa+ZJtPOEmMEIB/64gFcEql86dwVhsOoiATSVjNJ
	T6grWvHCcTeZuz6ZMEtqo0yWz1w00MM9bDqaswf11+u2tKqUlJQw5fk5WZmjyH8w
	xuX4rZKtOckm1iBR8+geIDHOo/yqic1u5Efqnujm+Sdw+94YQbpnoiJmUh003zEx
	aHCp8dOIISzmqPmVDuGJ/hkV1CGlhkbExUoCkJXOAlkqdYL1FOIsO9RRwAJ2ZV1l
	EK2u+J0P5gg6oEoQhZ6HmQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797255977; x=
	1797342377; bh=YXG+rEJECb9Xzbn/FbPJCjB+BuMCqrCvS7np7I56aFs=; b=p
	UWZ1+lEB7vUwcI6KOnXyNWssrz3A2jHhm7+M2Ox2/cl4f3K5pAyLQABPzGdeaZhy
	wogn1mCJa7Wi+ehR5RoeJsc2TMlyJLMy130t95SpphmXC4O2lTtmiSxcypCDI5dc
	pWKq2lBSj2Qd8G+QIGTlI/gzDHStXh/TRLz55ng899FeXkJOHF8bKug0WqadizCu
	bwEE+IJAMGND/rhNqw8aIkaMHCR3ZtVQlUN7JJFXt9txpbyQIYCa9Y7gf8YzJZL5
	My+Pr/Jo6CoRnasSMtPs/F7YMqbf0xhK1dZFj/TQS5/Z6Ue7+4xklWGA2dJVD/WS
	OG4XC8z5B/XN5lU8Agnqw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797255977; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:N6lKsH6QCPkbHl1Rue4HGCgUJvhTuOn1qCtrrA2+1hbR3FE
	AyXDP9Z5H5gHYyECkoon9eiNWuoGIhzMDsf5R5jB19Ni4nITOzfauDAcyaB5rOul
	V/F0p5hYhT0NF/e3qASII5jT9DCKtcB36a1SgI1heGvR2ZFQkj2j+QsTyxcGzE3O
	IDZAvMa27jIHnq077sZ9rOLvtUAAWgRxj/na14+MuLQjPkurU/w9bcC/MucPTwF+
	XUv40r2aHnH7Pw2msvapPXXTn44gUFPgltDmPe13/ZnIt7b90717TTNIkm8i3Cse
	BfmuAobdglQ86/YKJALvdOWmBLFva2Xn/enuCDg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dXNuZq3WecfiH/2e9iHp7SbLWWLAC0eQQYW3vBs9sCg=:YXG+rEJECb9Xzbn/FbPJCjB+BuMCqrCvS7np7I56aFs=;
X-ME-Sender: <xms:KfMfa4tRzbW-oK5B7Dm8RcSygziD71NeyifMuECzoPXylie-cLMsDA>
    <xme:KfMfa90yFwCPP7IeN9yGI9pzpQID6KvoXT0GMFgtjoePIJOano4WhOpsS-v6JuvL5
    bvA3X4y5GuAscODXX1d1GPYtuwYspGP_fyN3UaeAWwNtLHuOeTRkone>
X-ME-Received: <xmr:KfMfa1-OE5ZCpNCFwVtddQwPxFtFo9UwICxBA5CErVsOlU66r-2lOd1cE4-WgVlVtMOUuVgv8z7uJ78tTle4a1q1>
X-ME-Proxy-Cause: dmFkZTFFJNa6XfRRwTs9cNOb1MFQ9RcvC+Wz1C9Eo6crSC56fPpSLpXiuyjCddWcNfI56N
    gYDC8kqfyuU2PaKzD+bzCSTgDI8fBq0xdfxVczTo8oKk39qIFYba/0JeigjdjzrTCQqKfU
    BzHBTPsa8XRHJ4kQKt7eaMBVpxJ8tF3RNc24OkvkuY32wl0ofN4kqyoqqSorhTD+KHITyY
    GAFgCGq7AJTJgWIDxNhiAOgWS/ehzx9Y3L1Jw4cesqFvXJdkRTSch1NnkpAbhU+9d1/LMU
    b2/t0k9NkdCaLv6FBriC+JNZHSI59k8H1HWdrBsBSrZbwUuNpV8fNF4dsDcallNTVu6DZa
    BFLebdGshIXIzuhbuqWloA7H98zV3IrasovqDtINGYiSa1h/tApprwScoZ+u22dzUIVzK0
    9XbH29LLv2v291ORvBz2QpdjP823Ul13vdWFithbXc/A5AwTjNkKKXyDFalaB0jF1K94LC
    MGj1VbUB3GwGbyKb/OGhyjLrm1id6tnz7XJYgO757xbzUlA2zU8mSU4FNdZDrShdO7UjX7
    vi7iI91vQDVh2AMBeHhjxesE1j0QgFitZKs+H73CBVoWgiX1r+rn5g4V8ZAmiIF9nna7SU
    4bGoUKn0p+wEzyaLAz01WtqanjRDefP5hkULGgE3CGHjWmIu7EDiAUt14j3g
X-ME-Proxy: <xmx:KfMfazAqLwvXPssaweYtWVUKJr70KrW2ecsZ8YOLIJk7GFstWgSxzA>
    <xmx:KfMfa7B_DfFP64Zmxp7oQGbD-4HFUOeAWiHbLIT-1CfF9nKP7eISUQ>
    <xmx:KfMfazLdxl3kY-Ix5E5eV1CU4YbzLuG1dWVPbYd2HLB8OUgHIVUbPA>
    <xmx:KfMfa1TEcILufc0wB8WioHqTJDY34BcRlJ08mmTCDMYOCH-a2s8Vhg>
    <xmx:KfMfa7ui_IpXV5PBaGfFgpPJSsxulInYNzdOtBMmbAp62HudkH5M53Ew>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 08:46:11 -0500 (EST)
Date: Mon, 14 Dec 2026 22:46:08 +0900 (JST)
Message-Id: <20261214.224608.1872085532016545707.tomo@flapping.org>
To: miguel.ojeda.sandonis@gmail.com
Cc: tomo@flapping.org, linux@armlinux.org.uk, ardb@kernel.org,
 chrisi.schrefl@gmail.com, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, aliceryhl@google.com, arnd@arndb.de,
 bjorn3_gh@protonmail.com, boqun@kernel.org, dakr@kernel.org,
 daniel.almeida@collabora.com, gary@garyguo.net, guptarud@gmail.com,
 julianbraha@gmail.com, lossin@kernel.org, nathan@kernel.org,
 nsc@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev,
 linux-kbuild@vger.kernel.org, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
References: <20261214021223.716905-1-tomo@flapping.org>
	<CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_054620_881982_F6DA3FC4 
X-CRM114-Status: UNSURE (   6.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 14:23:41 +0100
Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> wrote:

> By the way, with recent Rust versions (e.g. 1.100.1),
> `test_u64_formatting` passes even with the old panicking way. `{:.3e}`
> seems to work.

Right. With recent Rust versions, core does not call
__aeabi_uldivmod() to print an integer with `{}`. If you want a test
with `{:.3e}`, I can send a patch.

