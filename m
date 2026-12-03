Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0BF606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nzHJDGoq;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=aNoOigGh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pqbSxRCxHJP9hspJpe5NR4/rHheigL+MeJK+tM4ksKM=; b=nzHJDGoqkVJtDva2bUGAPw62tt
	WtY3RLLNyRFXlLGANOvmsfp46ohd6Yu3+w5GTdvd6UDG3WagcevmWlGYgX7pJZwlNh4blckQwKI2Y
	KF8rbs8uC1NwlWQhpSAnOdAJySMgRLuMEjLx4QgFj1pjIh2uj4RKjAGfhLteGvYRbwzU8QxYRKsrW
	hwlNwWxaFchqE/BkS8T6ZVwd9TH4Gxq4fBkDYFtclQDCqPMHEDdmZf66x79uDXkb3b/IjNi+wmCKB
	q82zwPla0U8aOcF72+SOiwQKtVXBMu9LXqRno9RP4VkWC7XgGPQ2JrjJ+bUDDY2us00mXIMllT+xC
	4G3rXdoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8wD-0000000FB8w-18BS;
	Thu, 03 Dec 2026 15:41:37 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8wA-0000000FB8Z-39Os
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:41:35 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5786e099cso15028529c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312494; x=1796917294; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqbSxRCxHJP9hspJpe5NR4/rHheigL+MeJK+tM4ksKM=;
        b=aNoOigGh3L17c3S0Ro+5ulhe/58hvn3fdFPBMQZV7QaHTLXU/puWV7YwyY82DU2jfZ
         JjCuvayOSDCHSBz/EvsvDw71Gu2We57PVlul12H//GVc67JudxBVxiY7Rz7IU/wuXzMB
         NrqAufxwuRtdxHgI2fNOQ2VD7k1Y5ivRDaXDjqyXc1pq+wRoz9qW4/kP7zKDUzdTaqbD
         +iL9b4TlNjkFXFpspVzS94caZPaKQRqZ7hgKBOByLRpGHmT/KYtrRDC1SUFKdJxmJMj0
         ha5cNAdJbEyFC3jLRU5Ci4RWhfLJwaOOYZpTe4kOaqPG74pcS1HE556N05NHjeLFYw+z
         jjjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312494; x=1796917294;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqbSxRCxHJP9hspJpe5NR4/rHheigL+MeJK+tM4ksKM=;
        b=UB5noKesp4Ud9RHsvLw29ES8O8SX2SkRD6J7X64v1myDbmRNdpSR8Y7XhxMxyVrHFu
         UyiXWSOi9gVVH3EEt0oa3g64W5DzwAhyn5Esye8EqG020QDVcbDbJNeWlaDMVqNLCAIV
         XahYQM5QhnL+jjDIzokDN8BRB/yPGO9jZ6SlGUh3YRj79tmppag7fzCSEZwo8Q9pm5zt
         dzwkMup+jsew4IQ46P7dQ5eOCBt2+4cyw59ZmhKssCa9U1Be9IWg5X3msrzgwOvrhI3S
         0ltRS035Wp3NGZTle1l4i5BP9tLW4js7yzdDIrHG4/ehP/e/A49XzMP8yO3i21nBsU4U
         h5Fg==
X-Forwarded-Encrypted: i=1; AL+hErFzQcWdxGrK5x+Yt6Af18TtZURVSPSpAAYgnyThr8am1UhQIF+A9seZ518wPAkluUcZNcS81yyyVRLCZrWRtNWX@lists.infradead.org
X-Gm-Message-State: APuU4Z+omS7pHmHi09WNw6RomL09YRvFrTV196N4mZBxB7dLEmhi0XTQ
	eiuVcbejfyIcUmIl1yD/i23Kar9zjs95QY9Eyz+1QAsfWC6jsJkRSQKNuUR6nxJekyA=
X-Gm-Gg: AZFdTZf9iqfcDmajVof9ZWSPj8Xzpgjp4ofCM4RPP6OWAqf1UuFMZEXUlK/ddGFE0FA
	Axc2jZ/INxSAq/fjJLFST/xGrlHR98nlVeHJlawNx3FMV+e0ThAEmPeFx/ActUxkH5mK5ddYpG4
	uOfE+8RVx8kxbNuwRSP8ppzYRtLWIZncBmY+URhPnfwvYkyZEJKijWEDKpXTakqgHbTe1AwmzQN
	Do5oXXzP1k2KjPK2n8lt/Pu29qJJ7UNcl7/3TieOOcmkoIHytZkRpTeHrLgGJ75wSl8VDvbh2zd
	R7d5yA4mmHoC6vO/G+NAc1672IkRMKkH6Ru6xZjaIYvcHCmbiN32u3Foznv7W+Qali1fMklNldJ
	lfAyKS80yxP6wANIaphhInWXGN9QCa8Ot7bft+sTDomw1c30IPjmc6g2hOFkft8DPg27bUUkeUV
	HSJS8D8J4g+0vjLXfnGkMwYXC89A2DE+dosk1KshV0V+N53bqDxA1Ko9jkWNkHo+tJi958P5GF4
	6FQ3SXDINkT2xtuuVn/d9UL4pqFJ+oOt6UQMbv/NprCva/HDF2vPOA4HL9fjT+4vEm5NSI1HLr5
	Heg=
X-Received: by 2002:a05:7022:f8c:b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b55689eab5mr54651791c88.6.1796312493622;
        Thu, 03 Dec 2026 07:41:33 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm167740204c88.9.2026.12.03.07.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:41:33 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8w8-00000006lmd-0qSU;
	Thu, 03 Dec 2026 11:41:32 -0400
Date: Thu, 3 Dec 2026 11:41:32 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <20261203154132.GC1074888@ziepe.ca>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202141657.000002ba@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_074134_787965_2287A704 
X-CRM114-Status: GOOD (  14.45  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:
> 
> > This RFC patch series introduces the arm_firme, which provides
> > the common APIs used to firme service driver implementation.
> > each firme service driver would be implmented based on the smccc-bus
> > with common APIs and add firme attestation provider with smccc driver.
> 
> Hi Yeoreum,
> 
> For an RFC I like to see something that tells me why you don't consider
> it ready to merge.  Is it spec isn't finalized, or your have questions?

I though the spec was still alpha? I know we are still having
conversations about what should be written in it..

Jason

