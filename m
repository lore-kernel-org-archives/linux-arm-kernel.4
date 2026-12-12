Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFBE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 16:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PsQy+Qbu;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=YLX4hrlm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AQR60HAK+SsZGOLjXvPLtFhTotRjY7AsOki5O7F+nZo=; b=PsQy+Qbu6DuMRD
	LtLOqHk3Ax3FTUZMpneyoYmzYg25DBZIoOjueICBCVDtd0aSv3B0rF41ZS1zjaGYLvODjq1mFpPhQ
	acYjchdP1Fp6rfxHqEZda7M5bp7LhG2kusARIRWRBabX9XYN935BMOcjk02RWCL/ghQP8dk/aj4Mj
	dQNqQWAq8hk115GUmb32McjJTre51y0mak5Y0FxL9VjVXk0hjO6qjkBgl1ct+sqnQbaCRwNdFGHEJ
	USXmLJDBqyeKBvRzdXRjJQkT2pPdr1IvBrjG9eD+K7KW8rL7jmSjtDJXFOacEgTv6TmHGvy1JQ8c9
	bBXiR4q/HPFuZMSgLBcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPzy-00000003K2T-29IW;
	Sat, 12 Dec 2026 16:31:02 +0000
Received: from mail-10699.protonmail.ch ([79.135.106.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPzu-00000003K1n-2TNs
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 16:31:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797093048; x=1797352248;
	bh=AQR60HAK+SsZGOLjXvPLtFhTotRjY7AsOki5O7F+nZo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=YLX4hrlmBI/D5HWBT0bIo8MNV+jekHNOSikEApUneP8PALbrqAjU4u9iZ31y7QveE
	 3z/umvE58KtyVAJMuKCvBBnU2xM0oKm4REgIZUTt2153i+5FPQmFGXHoQ/fss4/vXe
	 3j2BlsXXUbUW8UgSoYBPrBxpcS3ypfj751v0JLgMxgxJvweYk0CxJ726YT61C8v+6U
	 JOCqg4mfRRESV2ZpYdShuGURLQYiG7xS9D9/z1cmnooPhOMlNzmjDMrC5qfJtVcPxJ
	 l347gOICnS1vYk90IQcNa3F0E4NQ3hjjpZKm9sPU0dtBtJvSJI7qQGmPgdKSp2kk2o
	 c/T8J2qeV1qrw==
Date: Sat, 12 Dec 2026 16:30:39 +0000
To: kaanbusiness03@protonmail.com
From: kaanbusiness03 <kaanbusiness03@protonmail.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>, Russell King <linux@armlinux.org.uk>, "Rob Herring (Arm)" <robh@kernel.org>, Tejas Mutalikdesai <tejasmutalikdesai@gmail.com>, xen-devel@lists.xenproject.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ARM: xen: update devicetree binding reference to xen.yaml
Message-ID: <a7e3gjWI7CmoMDU8oE7D1OTNOESZNJFjORb0H1Pn5cFPcOFsB3Hlf79dX7SdD7SKqgC7vkMpu1f_GYW0W45uF12XH43AbwV_o47xaffONns=@protonmail.com>
In-Reply-To: <20261212-fix-arm-xen-doc-ref-v1-1-9fc44ca5c012@protonmail.com>
References: <20261212-fix-arm-xen-doc-ref-v1-1-9fc44ca5c012@protonmail.com>
Feedback-ID: 143642345:user:proton
X-Pm-Message-ID: 012f91bf89d30c512c697ea4ed795cb070cf9f6f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_083059_138323_243C35CD 
X-CRM114-Status: GOOD (  17.14  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry for the noise, I just noticed a patch for this was already submitted =
earlier. Please disregard.




Proton Mail g=C3=BCvenli e-posta ile g=C3=B6nderildi.

Kaan ILGIN via B4 Relay <devnull+kaanbusiness03.protonmail.com@kernel.org>,=
 12 Aral=C4=B1k 2026 Cumartesi saat 19:15 tarihinde =C5=9Funu yazd=C4=B1:

> From: Kaan ILGIN <kaanbusiness03@protonmail.com>
>=20
> Commit 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
> converted Documentation/devicetree/bindings/arm/xen.txt to xen.yaml,
> leaving a stale comment reference in arch/arm/xen/enlighten.c.
>=20
> Update the comment to point to xen.yaml, fixing the warning reported
> by tools/docs/documentation-file-ref-check.
>=20
> Fixes: 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
> Signed-off-by: Kaan ILGIN <kaanbusiness03@protonmail.com>
> ---
>  arch/arm/xen/enlighten.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/arch/arm/xen/enlighten.c b/arch/arm/xen/enlighten.c
> index 25a0ce3b4584..0b7b7e3417e3 100644
> --- a/arch/arm/xen/enlighten.c
> +++ b/arch/arm/xen/enlighten.c
> @@ -251,7 +251,7 @@ static int __init fdt_find_hyper_node(unsigned long n=
ode, const char *uname,
>  }
>=20
>  /*
> - * see Documentation/devicetree/bindings/arm/xen.txt for the
> + * see Documentation/devicetree/bindings/arm/xen.yaml for the
>   * documentation of the Xen Device Tree format.
>   */
>  void __init xen_early_init(void)
>=20
> ---
> base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
> change-id: 20261212-fix-arm-xen-doc-ref-342e89c407b1
>=20
> Best regards,
> --
> Kaan ILGIN <kaanbusiness03@protonmail.com>
>=20
>=20
> 

