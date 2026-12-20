Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A62606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fIfglBOB;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RDlVFih5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QWUcgEqUMnBsmiWcriZdswG5pualDk+HSaRcWyOkLUg=; b=fIfglBOBm/daPEt0lP2MLs7oLw
	6IUu4GIVPDOjwd/ooXqxxBjlaMQ4zbMG+4LIf2lKjN+SEIQaBqKz0kvD3P6O+CFFDoXiIEBtu4ALh
	sRbwQ8x5es+eFY2n1Pd75uIOWWxFNT54l4UO+SDf5kP4hmt1Sv9XhNYizu7PwLLusgn924WL42MKl
	DaVLgtSJFLPAPlvxAGTUrLn9PRRfdedprlrfLJZ8RFgExalzKTab7fUYMVS2xiCLPwL3qkT7fg5cO
	q+FaFoOR2M8SWFtakTei64cTc8hgTIQgN2GZ2TzVpm69o3BmB16FgIof2W1U7GsZMyD3Cd3dYP7/4
	M/8bQaqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDAu-00000005w58-1XsA;
	Sun, 20 Dec 2026 09:25:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDAn-00000005w3i-42Ak
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 09:25:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 19719600E6;
	Sun, 20 Dec 2026 09:25:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58F3B1F000DC;
	Sun, 20 Dec 2026 09:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797758744;
	bh=QWUcgEqUMnBsmiWcriZdswG5pualDk+HSaRcWyOkLUg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RDlVFih5oXZEGChSzoKqmDg564NUIdCftKwHeJEw6x3X3GX+JY9JJ3Q/5olsKIl2L
	 K7K084tOtRN+GJ5cakPY1f9B9RLpAsCi/wZD/7g/YKRiigmh9JEXwGQSEpdQvQb0ar
	 7pd1Y+xvmX2ZbmpzHeRiqZcub1Jz7Vj9S40vkekk=
Date: Sun, 20 Dec 2026 10:24:59 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: dongdong Cao <dongdongcao84@gmail.com>
Cc: mripard@kernel.org, paulk@sys-base.io, mchehab@kernel.org,
	wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] media: staging: sunxi: cedrus: Drop shadowed sps
 declaration
Message-ID: <2026122036-subwoofer-showgirl-0e07@gregkh>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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

Please do not use LLMs on drivers/staging/ code as it does not help
anyone out as stated in the past.

