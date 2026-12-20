Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF3B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u2cn1VxD;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xBNN86ug
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hkXu0S+CK2dCAmzuSIRf/zwm3rTmKu7EbtpPAIWOSYI=; b=u2cn1VxDEMYys7bwHYcZcNjSjH
	I4Prw+iCGbOOv+CC9B18VtkLlwRPZt2lD2xQw/JPUYBB9Rmkt2yq0vdnuR1qD3Pfb5uxwpN1z8mYb
	A/0Cmxj5TBI+1HQU2eNclyFbYx5QKBQewVuUSLPsUSpdCLqEPD3Bv6Fxhywtq8wSxR8msd6TLfiII
	wopPnZF+XVyTEc57+pAVM3CxzHXfA5Sm5Eau+ZdAJHXsupUHYPnIG2z/NVTN9YvF9YJRPmVPi4Hs5
	RO/CGqkPWgqtAwJ7uwMjsr0W5fcDKhzCoYBvP/iSiiQHGJ7RQ4R+EGINTTe83wIdStUW2BivU1DBw
	NYGEtvkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDAm-00000005w3c-18NJ;
	Sun, 20 Dec 2026 09:25:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDAl-00000005w3R-0HGx
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 09:25:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55B96429F3;
	Sun, 20 Dec 2026 09:25:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D5D1F000DB;
	Sun, 20 Dec 2026 09:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797758742;
	bh=hkXu0S+CK2dCAmzuSIRf/zwm3rTmKu7EbtpPAIWOSYI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=xBNN86ugEqdbU2QGpkYim5QiUtSrJh8/Qq19tRwFBeUQ5yrx4am6/O/inqHRyxPa5
	 nC5dbZyVNDFHuv5/85NAIwJbmsmhJLaiKBqQeY36KJ6200/cfGDG8CunSwmaRt+kqy
	 xsvSLHE+EGQrd2DDgKDgxqNYB6UIfU8xsAjPy2lc=
Date: Sun, 20 Dec 2026 10:24:24 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: dongdong Cao <dongdongcao84@gmail.com>
Cc: mripard@kernel.org, paulk@sys-base.io, mchehab@kernel.org,
	wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] media: staging: sunxi: cedrus: Drop shadowed sps
 declaration
Message-ID: <2026122010-arson-imminent-46b6@gregkh>
References: <CAL-Ay8j_r5vp64GYgB5KHMkxJTS46PDvephfdfr39TZr3fR+Mw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAL-Ay8j_r5vp64GYgB5KHMkxJTS46PDvephfdfr39TZr3fR+Mw@mail.gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 01:04:56AM -0800, dongdong Cao wrote:
> From: minyu_c <dongdongcao84@gmail.com>
> 
> cedrus_write_frame_list() already initializes sps from run->h264.sps.
> Reuse that pointer when computing the motion vector buffer size instead
> of declaring another sps with the same initializer in the inner block.
> 
> This removes the Sparse -Wshadow warning. Rebuilding drivers/staging/
> with C=1 CF=-Wshadow on x86-64 confirmed the warning was gone.
> 
> OpenAI Codex helped identify the warning, remove the redundant declaration,
> run the build checks and draft this commit message.
> 
> Signed-off-by: minyu_c <dongdongcao84@gmail.com>


Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot

