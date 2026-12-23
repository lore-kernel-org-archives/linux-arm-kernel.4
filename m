Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CA2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 02:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=goLy7cKQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjGorRlU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:Message-ID:In-Reply-To:Subject:cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uMA4OulWxfkkYO406sRBWInhIcTMou4Q5ex2elORPnk=; b=goLy7cKQkE904o2wkcbBT+uDdD
	qI6ASSvL3qSGTVeY3Cle8AOnNMt3p59CxpREtRdz6KSYwSQJu2uaA+QgCFP5hFCMMVjegxsNWyErM
	lC3ENYrPvw/6Gb55x2zpTOQGY+KnmcqClN+YucdrYgkZnzOaOT4YjZRf7IMyPUDvfLqepHvM7YjqX
	/nZ0hxHYSzzyM/zPM2up3dXYaVydAMqeRZsPiysa9juP/VsrFEnhe8ksBxu6A9fr18fnNDHbumNNs
	Cj1YyV/HpLcV7q15DtwS8V+kE5LmrYdypvuATkSG8bFW44ckaBPkLYXv21Ste/+mKuzzBK89fIouU
	7xdnuGng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBhS-0000000BwOs-0AMJ;
	Wed, 23 Dec 2026 02:03:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBhQ-0000000BwOm-3cUm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 02:03:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2FE9442AAF;
	Wed, 23 Dec 2026 02:03:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE7D1F000D9;
	Wed, 23 Dec 2026 02:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991408;
	bh=uMA4OulWxfkkYO406sRBWInhIcTMou4Q5ex2elORPnk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=GjGorRlUWUcW754vQdb3TAuLumvX5MUENUJ2oyWN7zhg7W0KnswTdW+t8XU1uq0PE
	 l0JCqElfNMSSj5/GvoEB8Jb6cHwFYA1X0gG1eKkEWIDU6u/D1A1MeZ9SMQGYg3Ey4H
	 XugfFXiAMWjRHfvTnSlUwpeF0se8hTCFNxJuVMMgejEmRDd9i47/fG97w4q2eb8jVP
	 zPVjyb5NsPMSmXXE3RX9bz/Uxe5Wsz+txnOtCoVg5YSt68/eAhBY3QWOQEjyyUHBdW
	 hjq9moTpSpaUe6zVvw6aS5OqEaxU3Y3jP92x+snW8NjPdCvNcH952B9glVxMsdiDk9
	 i0bSnhvUPRPAg==
Date: Tue, 22 Dec 2026 18:03:26 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
cc: Stefano Stabellini <sstabellini@kernel.org>, 
    Russell King <linux@armlinux.org.uk>, xen-devel@lists.xenproject.org, 
    linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] xen/arm: update reference to Xen DT binding
In-Reply-To: <20261218015903.54667-1-danielgabrielteodoro17@gmail.com>
Message-ID: <bcd2fadd-625c-5207-f988-2d8a7f28972c@kernel.org>
References: <20261218015903.54667-1-danielgabrielteodoro17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Daniel Gabriel Teodoro wrote:
> Commit 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
> converted Documentation/devicetree/bindings/arm/xen.txt to xen.yaml,
> but missed updating the reference in a comment in
> arch/arm/xen/enlighten.c.
> 
> Point the comment at the new file.
> 
> Signed-off-by: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  arch/arm/xen/enlighten.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm/xen/enlighten.c b/arch/arm/xen/enlighten.c
> index 25a0ce3b45..0b7b7e3417 100644
> --- a/arch/arm/xen/enlighten.c
> +++ b/arch/arm/xen/enlighten.c
> @@ -251,7 +251,7 @@ static int __init fdt_find_hyper_node(unsigned long node, const char *uname,
>  }
>  
>  /*
> - * see Documentation/devicetree/bindings/arm/xen.txt for the
> + * see Documentation/devicetree/bindings/arm/xen.yaml for the
>   * documentation of the Xen Device Tree format.
>   */
>  void __init xen_early_init(void)
> -- 
> 2.56.1
> 

