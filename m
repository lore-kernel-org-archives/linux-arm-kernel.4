Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9839606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v+zm4gLE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpnXRhQX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G8f7jGb8JH5yimr5GQpcnZdvcG5heih1stfrHrShaus=; b=v+zm4gLEYKJzU6rPIrP4dl8Vx8
	hQbi3DLfHN9qfOo29Dwd7XDWUqBjux7TtVUk+p/EG3fv4Z3j6Co6F+5u1JY1OiwVsyPRY0aVb19Mk
	Iv8jCx2ZsMF1clCpW4aK/7schH9WGHLIaq/yCRs7q/OssA39UJbRqIsAk4292kGK7AYbR3g+uRInP
	ZLFA3v25iZgcaM87M4yAdegnm8l28GHHQh/e1jsOXKh4DGOP9sNtbscj2EGLaGuOWFLIjELUHok4J
	Lr+/KzBfhMUTDXg7FJx9Ytx7nZcn+CjdIyRLC3SRjEwM242x+HO1Uh9eVYsnCc4ZdkMdZ5T55EKNW
	5Kjmim2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWav-0000000BKY2-3lyJ;
	Tue, 15 Dec 2026 17:45:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWav-0000000BKXl-24IO;
	Tue, 15 Dec 2026 17:45:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0320643EA2;
	Tue, 15 Dec 2026 17:45:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B342C1F00936;
	Tue, 15 Dec 2026 17:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356744;
	bh=G8f7jGb8JH5yimr5GQpcnZdvcG5heih1stfrHrShaus=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SpnXRhQXNnyqrOwtrw99MQjwbohMS0fd6vwH3/FzTfrxTHN8r+aK4KK/tmMpZQY60
	 2+SvRbc+BkKBD75l3YVR+N2Ffew8aFOFlwuhcMacVRxNtUFDgVX5UYqEy6j19DUEt1
	 PkklVm1YswuR/ZDokGEPzy0+FmROfI1q/fuiqKh69P8A7R1xERyhtg2nIkrdKa7TGk
	 wLAV5UMp+FvDauP3Ug0FJZMBy/S9VNGyB4GHQewxAr2c2wLB5DTSEguFGUHYBnEPDZ
	 SqQYkOyZmLTJdcsTKtA1KNsGtwJ2w2TrelfoO+MBf/cA5n8THuzmkHTiW0jEm413vZ
	 na6p4nCkHaKgQ==
Date: Tue, 15 Dec 2026 17:45:39 +0000
From: Lee Jones <lee@kernel.org>
To: Stefan =?iso-8859-1?Q?D=F6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
	Navid Ghahremani <ghahramani.navid@gmail.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Message-ID: <20261215174539.GE87716@kernel.org>
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com>
 <20261120-zx29usb-v1-2-b0433258e51b@gmail.com>
 <20261202171205.GB98551@kernel.org>
 <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026, Stefan Dösinger wrote:

> Am Mittwoch, 2. Dezember 2026, 20:12:05 Ostafrikanische Zeit schrieb Lee 
> Jones:
> 
> > > +static const struct mfd_cell zx297520v3_socsys_cells[] = {
> > > +	MFD_CELL_NAME("zx297520v3-socsys-reset"),
> > > +	MFD_CELL_NAME("zx297520v3-socsys-power"),
> > > +};
> > 
> > Where are the drivers for these?
> 
> The power driver is in the next patch ("pmdomain: zte: Add a zx297520v3 power 
> domain driver"). I'll mention it in the patch notes in v2.
> 
> The reset part isn't there yet, I plan to submit it in a patchset that adds 
> support for the Ethernet controller. I can do one of three things:
> 
> 1) Simply mention this fact in the patch notes
> 2) Remove it here, at the cost of an extra patch for adding the line in the 
> Ethernet patchset, spread across kernel subtrees
> 3) Send the reset driver in this patchset - although that will just move the 
> unused-for-now code from one place to the other

Either 2 or 3 is fine.  1 is not fine.

-- 
Lee Jones

