Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3855606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bic8f2hE;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=A8kE0bst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=; b=bic8f2hEBQCmDwjV64Ki1T9LXn
	4C5kk4phE9j2744OBiQObJCeDFO8HKmSqceo5CBBvtiF2jHmxQHae11WcEa3m6UVJ27erenDgRZdu
	NdsIPsS0gywSTPajApEtprw4h2Wfbz1i2jP4DMJm30ABkAu71EwXlKDuqbjNJ4gQdngddIan5+H6q
	QisMoSyIwlYWCx65jw7GRNSMcTibv75WZ57dOMNFkzOHG/vf3yiFv/5zSiKrGoZG9i8SKef973lRX
	6IPle0O/HH7uD0Htu7mQE66Or2YToHgJkthRzUvJ0W5Q+Ra0X8e+fMkXhTwmDkzaxKYV37Zv8MOQD
	kcUV6MyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3A2-00000001GM2-1rUo;
	Fri, 11 Dec 2026 16:07:54 +0000
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc39z-00000001GKr-2Oww
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:07:53 +0000
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-55e6287f7ccso9985291cf.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797005270; x=1797610070; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
        b=A8kE0bstO2/h8G/HTcg5io+sBvZbewcjiP3reUnZT11i5DXeGmMYOInLMEI04Ly7SO
         MaEL6turLbOkZARVwv7I+j0IdRkzIX86WbbzpCZbQcwi2fnii4nfCnLIDcdyZntcdg05
         koSR1IcsPNksSqQpT8orJSZkyGgg0ye8VieF4tx7n+ZqszD4F3XBiZwiQQ92FD5bIfK5
         Hh3CMRmcL7BlngLZSo1QsR66bwikchVPtixvsUyzezJshQwqzeiCmcOT8NMwPIzcpZ8q
         zUKhhuGQv9UOSnj9Xjdptmyd+HKgeSwytMYR7+gkCGKVTpIcwWqG8H7GtVCyfSRa/a/T
         cc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005270; x=1797610070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
        b=Rpgf0lPanndRhTtcMb8LO9QErwGBM3dqStddw9ZZn3vx5cgOdbPfw7ebtXw4pot5z9
         DK+XbkESoawwlNa0PT1CvOq+UwWTdglkCS0duPvK++oU7K9+74Vv6DFS+eqj0P+9rwc4
         wHOwnKLYFemhwZoS+Pbr4wcrirldm/gD+mLC43rDbVDTOzd2RaZpk0Mah55d0IjNbVoI
         XAzpsyiXPMeSUzYMSNmig5E7JE3/taTOVUNmj2KMuohox4NxBHGk2hkkG0nyk1YbOsAu
         nwj+1CYHjLFx/HlFZk/vhXHr+1d7+G4tY1WEjMyEG+8by4MIpEcx0tfi6siH5vsiMGic
         se8A==
X-Forwarded-Encrypted: i=1; AL+hErGHgTemZ6wHQRkyGvs1mRvuuXxwSiG7ILjPIos6oNxlhFFbmDSnPhUI5sZmSvW7o9mGi2GzLlJMhzWdJQdJoVcJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+kXnr1Lo9FY5s5K08g+1uph97x3OLazxGa1M928VCEIy2i9kQT
	9YQO51Ef8KYWIXyIxBd1Tk5hWy2/XaSY1r5Wco9DNNW6450RgTPOzre/pkyydZ5ZWfA=
X-Gm-Gg: AZFdTZf1WwkAlalTAX4KMMGRGz38SNevahuKz+Cm+dWsRebK9paFtCvakwMMXdnu9Cw
	B8OEkzqg8UR5wSqTrokkHBg6sB31BovE048EkmGVZ6gqE20E2PuxuhDAIUeqEiqRRrUPBnovRsd
	Ki4E0VhbJm/st2Q7kmQ7WJN1IWjYn/tNQ7UWlqid7ruje+CUj/f0jpcCZh47P1pJMmy+GxWESiH
	B0/arzN1SZ+nWbHXJ3coDa9hz8Zt92l5cPd/fFMMBzZpxZ5UOiK5bET+9mGFaFHKkQy5AdNZr8S
	V39dmMphwKi0Af4fvYnKuXh33GE3yIK0bvZa8MHly26mhG1fWoHzM+0LBPbLAlYfz5FcotydIzF
	fmL05sCVSsIIozAzwcpHOEELZqaUvzOMbDCEQpLF2CRvUsw9ZNwsORUk4nYddJhYlNIhG8495jT
	Q69+ynLfgFi5UE5MQkDSWY3r8LA9Bx8QRG81ZcezrLWVm0CgZiy4DqVjNHFhGAX4VgDaYsa4frV
	OgFjYYQEHPFdVsSdCmCTOmeozpk2pVtJp19GpoShHvYrqTixCTYb/PVF9+uCeEC/eWh+zgFdQ5j
	P2iq1RhB3vvLA+QkH3wRjqnEo48timiOamo2QR7MF/Hzj5iQAFsMlAOSWdiaDu+jVGYniTuqzNB
	OuaUpLBx4gdx7rgzPXSfSThj5hzLmACY=
X-Received: by 2002:a05:622a:1391:b0:55d:80af:ecbe with SMTP id d75a77b69052e-55e990ffcc8mr55099771cf.67.1797005269955;
        Fri, 11 Dec 2026 08:07:49 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f144c4sm24299506d6.40.2026.12.11.08.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:07:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc39w-0000000D48z-2sSb;
	Fri, 11 Dec 2026 12:07:48 -0400
Date: Fri, 11 Dec 2026 12:07:48 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sven =?utf-8?Q?P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	kernel@collabora.com, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 3/6] media: rkvdec: Use the DMA API to map SRAM RCB
 buffers
Message-ID: <20261211160748.GF2497031@ziepe.ca>
References: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
 <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_080751_611172_2411EB74 
X-CRM114-Status: GOOD (  13.86  )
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

On Fri, Dec 11, 2026 at 09:26:08AM -0500, Detlev Casanova wrote:
> When an IOMMU is present, the SRAM RCB buffers are mapped with
> iommu_map() directly in the device's default DMA domain, using the CPU
> virtual address returned by the gen_pool as IOVA. That IOVA is not
> reserved in the DMA API IOVA allocator managing the domain, so it can
> clash with other DMA mappings of the device.
> 
> Use dma_map_resource()/dma_unmap_resource() instead, so that the IOVA
> is properly allocated when an IOMMU is used, and the correct bus address
> is used for the device when it is not.

dma_map_resource picks specific IOPTE attributes assuming it is a kind
of MMIO, this driver is OK with it?

Certainly map_resource is a better choice that iommu_map..

Thanks,
Jason

