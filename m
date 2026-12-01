Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32408606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PQhnTRMp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VX8RtEe/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iITTCpCmZQ4KXSSm44QulAaAd5qcIpjs1amakTEbMIc=; b=PQhnTRMpD4t02azlCq/b/OGzFE
	lRFS43241W2z4z+DsXkox0CEMvoFvhOTq0yE5MwyPuA8kaUt5S/2UqKf+lkm34f1ArOdvjOdvvU+D
	3/f6iwHlSKSsQBjsZ9MvG+r6sMmG1WwivUt1ckC7BuTvuwOfTf9UbN5aBXSvIQMPyl/ZmIQ/Ck/01
	pf+yC6iYBCWQOLxl0mNa9WUUaP2Sv7yJbIM8mdUFRHIqVEDpS1oDExXrRBrjyxadTltW1iNzjSNNG
	GKWrh8e5wxzH9lB4l64X/9rxb1LD5IL43h95mZMyNpr7Czh5EtQoGRhtPV2/tOH5XO4DSSasr+otF
	/8ObJ9wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLee-00000007V31-0TJc;
	Tue, 01 Dec 2026 11:04:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLe6-00000007Ux9-2uiH;
	Tue, 01 Dec 2026 11:03:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F06966248F;
	Tue,  1 Dec 2026 11:03:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42A81F000C1;
	Tue,  1 Dec 2026 11:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123017;
	bh=iITTCpCmZQ4KXSSm44QulAaAd5qcIpjs1amakTEbMIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VX8RtEe/8Hro/wjyORqWgfwcIUdOPqQhpfREnSP75Kzh/uqvc31C5tdWOkvF9IdxQ
	 wLLjb2nITRRE/ZsvcBaW2TO+BG9+hRMgcYhGj4xvQqXo/gXves0EYxEG/gocNiAeIm
	 DAVwZ2RCOROSkTjf9GN/WWRZH705QLxM9J8qGJKQIOy1aArfaAXzw8UJfddpq+YTxA
	 aMkT94H3Kc8DJB3AveKZKmtKXRRWn8HTo3PXUJSVAzvRpsi1OW1RZ01RnbQmJPYUKs
	 WEUSNoqAhObwDiH5E3Qi6RyOQ/We6X8ODY7UdZ+6Vkbgl6ruO/kE6CYGwGBSFo1tj2
	 KljeR84qdMQow==
Date: Tue, 1 Dec 2026 11:03:29 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Andreas =?iso-8859-1?Q?F=E4rber?= <afaerber@suse.com>,
	Andrew Gaylard <ag@ffroot.co.za>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Dan Carpenter <error27@gmail.com>,
	Dvorkin Dmitry <dvorkin@tibbo.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	James Tai <james.tai@realtek.com>, jordan_hargrave@dell.com,
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-realtek-soc@lists.infradead.org,
	Maulik Shah <maulik.shah@oss.qualcomm.com>,
	Nancy Yuen <yuenn@google.com>, openbmc@lists.ozlabs.org,
	Patrick Venture <venture@google.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>, tomer.maimon@nuvoton.com,
	Tony Lindgren <tony@atomide.com>, Tzuyi Chang <tychang@realtek.com>,
	Wells Lu <wellslutw@gmail.com>,
	Yang Yingliang <yangyingliang@huawei.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>
Subject: Re: [PATCH v3 00/12] pinctrl: Fix memory leaks, OOB writes, and
 resource handling bugs
Message-ID: <20261201110329.GJ90630@joneslee-mac.roam.internal>
References: <20261127140602.2790001-1-lee@kernel.org>
 <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026, Linus Walleij wrote:

> Hi Lee,
> 
> no point in holding these back because Greg has said
> we must fix these and so we should, so I just applied all except one:
> 
> On Fri, Nov 27, 2026 at 3:06 PM Lee Jones <lee@kernel.org> wrote:
> 
> >   pinctrl: single: Free pinconf settings array with
> >     pinctrl_utils_free_map()
> 
> This one has a nontrivial merge conflict and needs rebasing
> on my "devel" branch or linux-next
> whatever you prefer.

Wilco.  Thank you.

-- 
Lee Jones

