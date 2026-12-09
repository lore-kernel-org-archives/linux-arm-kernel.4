Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D596606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JAmOvJLf;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CjcH67RV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FDYLF/RuqKQKQUm+5wonAyn2DqqnLs7xAhkGnW02He4=; b=JAmOvJLfUeKF1jvxkO+S0V5kvX
	gXeiBZ1Sos4aPzP6A1kqX+FyuvfIjJmEjxoXica/XdvxeeullJeRWlR+q1KXv0H5CW8g2rqVOPgpt
	L91u3NxG8/ryBiOFE9GvSmLHQIJicBJ2gmYkMfzVpdW/PjkVI5SiKQNfZBWKDCYUANGYiEngPWh1K
	maayl8nmPDSLWL9MpKVVeTeibK2EXvZp4zUrB+6vQzM4NlycSuYskp6lYxCfTtMQd0BxmrQlVL5Pm
	h4alCKJvcG5iC5yepmAIw9b1OGRzS3x6eQUJ50ytVgTDAKyUcmYTKD7G0CbU8xwcA4he289gzFRnW
	Ahv60Y0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGVs-0000000BxAp-2dfb;
	Wed, 09 Dec 2026 12:11:12 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGVp-0000000Bx7D-0PSR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:11:10 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo673147f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796818266; x=1797423066; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FDYLF/RuqKQKQUm+5wonAyn2DqqnLs7xAhkGnW02He4=;
        b=CjcH67RVIQ2AuM6MRTPmwoj91uYKtH5qT3tiqMGl4N9tXWj3JI/t1UJqOa/KOqRo6S
         HJ5oXoktvjoB+ddpIJbJLqiHfqQh6RiYT0sruB9yFzD7zBoqfDqHOB8k3yRAU+T05Vfy
         znyUj/nxelHf+veOD10trBljC/eqYHkeSRynPxkmWhErqfdf3dHRKXhPPNruaId8uItk
         9elqCGyZUQQ4tWNQaRAkE8TfGfzCYgQJOZkNAfDxMx/mTRj+y+a7wFjAFRUnQc3ZS1yB
         /VfAz/t2bzNvDLnD2qI9CKRAKDQIYQOppxy78yfaMPyegRK8FjeSeqKhTI96k6HLIppB
         zV7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818266; x=1797423066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDYLF/RuqKQKQUm+5wonAyn2DqqnLs7xAhkGnW02He4=;
        b=Xvq8h9bDv2QipyK72jyLBWhFLxM/PJWfyNjM4uhxzWRntelusDfaa3V8wCrgR/P4Yt
         1LtKSz6XSm2ova7jj4GLoqyCmdrbQtWHbMJYHBBiTkWEUNM3tKDO7ohsKRu/5iRlnP+o
         3I9TucjzTOpBa+WIgNntoeCbwnCbapcrGMjEtIIM81QsBE6zO/EvgPByGpeZ4lbvIJB1
         4fWdTsxX01zK3+l+stFKl0XSERZchYFTr/euKqloJCV3GU28pc/FjaF00zDevDpknJMn
         nVE96yLxkBk4ZhQdJ9rLTAEPXgu2RulrQJiU/b2XuvQuSzlEVaq8UYGMzp6VWDiB27XK
         m6RA==
X-Forwarded-Encrypted: i=1; AL+hErHEpBYAwMr//s8+JvBwpAc3l0SU2MSq5sGwBXgFRyIn4RQdpgCvAEjmv+cFUhvSBhVFAKMugqcuAMiy9Wf4tEDK@lists.infradead.org
X-Gm-Message-State: AB4q+uFM6g3SHcUlgMMC5pPASu8lpfGSK5G7TMVT9dh8tBhDc9iYJpfR
	JulNt/bGbYgoRKth52NdpJ/NNcSBUMIKtVy4TTZ7ppuDkrB4OQpShcWFzi5nYhfd+Ck=
X-Gm-Gg: AZFdTZdhtLStBP6o3Xu81+YF4UtlsGQnti+MHiVrAS+yNT7xz+oYqCkCGg33PN5UXJe
	zLsh7i4R4nYZ2woMgDuJl3EJMrc2KDStavSNpRJc2QdEe1fJYedvBuLYs+JFCUPJq6Ti130gCvR
	8IU3okOqhw88ZxH83QCXoMPvRHwT9pYQbDTFnOjLdXxHNr62fvQRKXec3FMnlodZui65US76KPK
	cCu+vMkmUdsRRwCE/i/U6ABHrBS/mKIyiya4hbjIFypK7/FYz3D/FPqCZrDTFsC/iiyUer0xNEh
	qsowGKaUyqL3tdSzO7Y8W/eO2j35orynHb0USZT3wCwi/fR7OUsPpwAIt+zeebpACsHu32Tjpu1
	OkhXAm03UGJJJ2ZYGg6JfGdrd/f3EWEgSgRaxx4jxkd8IiwzGU4iiYEdwi8yp0jPZyr3UZK+VcZ
	rwZPhp9GY6uofJRaQ3ZEHlvhpZAL/X0+iqqMnIJSlyxxAHblZW99TG0vAVE1VTI+zsO1IAvUlON
	bD85ZXekCJyT/oRHIRShXhQsi9tGl6W02bi89MkmQzjLHdK5yLhVfYUjt7hFqUHdEbAHRrjvLCg
	lSwRJUV86OSzFSHTgD9N4XIVy5c=
X-Received: by 2002:a05:6000:40e1:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4dd8325a840mr12061301f8f.24.1796818265682;
        Wed, 09 Dec 2026 04:11:05 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm5126988f8f.0.2026.12.09.04.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:11:05 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 9 Dec 2026 13:15:08 +0100
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 20/28] dmaengine: bcm2835: Support channel subsets in
 a controller instance
Message-ID: <axlGTCowjV_hYpHy@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-21-andrea.porta@suse.com>
 <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_041109_155071_C5B47F6D 
X-CRM114-Status: GOOD (  20.58  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

On 22:03 Mon 30 Nov     , Stefan Wahren wrote:
> Hi Andrea,
> 
> Am 27.11.26 um 13:22 schrieb Andrea della Porta:
> > On BCM2711 the last four channels of the DMA block use a different, 40-bit
> > programming model, and are going to be described by a separate DT node
> > whose reg property only covers those channels. The driver however
> > assumes that the register range always starts with channel 0.
> > 
> > Derive the index of the first channel from the physical address of the
> > register range, which is possible since the DMA block is 4 KiB aligned,
> > and only consider the channels covered by it. Channel numbers, and thus
> > the dma-channel-mask and interrupt-names properties, keep referring to
> > the whole DMA block.
> > 
> > Also describe in the platform data which channels of the block use its
> > programming model, and ignore the other ones: some device trees, e.g. the
> > downstream BCM2712 one, describe channels with different programming
> > models using the same compatible, and driving them with the wrong one
> > could corrupt memory.
> Is this a real issue with upstream BCM2712 DT including this series?

Upstream DT has currently no issue with this, that check has been
added to avoid memory corruption in case someone is trying to use
the downstream DT with upstream kernel, which could likely happen in
practice.

Many thanks,
Andrea

> 
> Best regards

