Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BF8606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 00:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iXw6lj9V;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HoJkqhxi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RNsELIjYrV98/8swDu+qMtmmARC6uZxsquVbrVdbgwY=; b=iXw6lj9VaC04aJ
	nMZsLLXFji38OM4PIKrZaQgjnbwlhlFYffl0G7zpkLxaRSub/TbjCa55/Z34vlK4Br3cq99EW1tga
	yTgQMMEqO15YV+xOKTAnq+1ItHmH8U1n6qnGMGAqsJpUQvRfOwo8gBOrD+W3WRtUNmMJZC0n8JrUa
	uLlYdrTtReA7LGF7JMLcF4iyz+S12QAXKQ2lKB+jYUxKP43ZZWOZQxznqS+leroVW2GBG77VJpcuU
	v+Ytj7idhXMFqLwylTtI2X/rHkd/vGBZ/GfaPJtAqsVnPKQpyU91hqz0JgLpUjLKdbs7va9gSHY/h
	SlXtnrOLRPvcz2m3aQNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuMr-0000000D402-0U3u;
	Thu, 03 Dec 2026 00:08:09 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuMm-0000000D3yQ-02UD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 00:08:07 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so4877829b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 16:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256483; x=1796861283; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNsELIjYrV98/8swDu+qMtmmARC6uZxsquVbrVdbgwY=;
        b=HoJkqhxisDHQCU7mIAfvHHdKXeVQePCObXYIpZ0emE4D5BD0Z4HRxAimfFrArMVYPd
         u7uTY0FzsLIQZnrisuZHtvXHla7lidRre1YjrzVoOU8RzfaPwJzwWKbjc6WZF628Dirh
         pn/p1gpBLM4OvDMDTla+zfAG7+fWjdXXQSm/DeGM0GvRyHp5v911kj1Cz8RHn/RrFCd/
         QlRO67mCtWw7RbPPmQ7tsw4IIZ2VuRwhjiibgskmVwdQBFG1S+VMXwaMXsFhy6TIpnZc
         46JoSkO9MXaX8VTWCgqcKw5yTDFnRVdpDlt2ZcJq/o4Wl1lDmojfqJFUPX+dLxNpQj+j
         usGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256483; x=1796861283;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNsELIjYrV98/8swDu+qMtmmARC6uZxsquVbrVdbgwY=;
        b=DFoESxmpCY+SdaGVkdz0O8R9lwlXXljLdto8C+xy5hfqicoi83PKWrS9An3KDPbKUE
         lrENHt0gqN61scjMLsKCndaggtWY/0OOhoMe2KU1Egd3vhc2P8FEQ8RpiSmeTh3yRyzw
         aCsSv0pHW6Bn2WjFAHyGxD0nmKlGXLW/qub1T7wmznu14Z4VBVOdjcqWPidOR0XDJB/p
         A5cf1bjWtIauXIQiysk7GCLrRQymtM4ejZyAmaYHuWOW0GqjKpszBhZ7tGUI7Ib2xaeY
         +Kf0RvVBwRLbDo+5ZNQiG3U2vpqZYXhabOvBWBCh6ZmLQDruWdrP2LgjUKivlgKjbNA6
         ywQQ==
X-Forwarded-Encrypted: i=1; AL+hErHz+EO6N27djQAtn/pmT7FP94M4cJTSz6unmkkiNL/zcePqnPH2J2APTM4d0OMlJFGLRAfXV+PXZ0I/6AoGZq7B@lists.infradead.org
X-Gm-Message-State: APuU4Z/7VjFLxmZqi2+NpoHGFQGxOyUpM1TGCMe4MKNmc79rGpXyyg8m
	G/s8U0RkH/jpTlYNclkglsXw5ny1ePOtcSIRoROjsk+l5Ywrz1p+R8Mdlh9oyc2saio=
X-Gm-Gg: AZFdTZeyTvnCDA13any1Mw3x8kqYaPiOVniDpZYn8truykSb5ku6bE22bhIbytiQ5oe
	lMSk7aU2E1i0IjJrkbrpGOxaYlgvNwAHNZS0HJWA6t8EnRvALhHEgLEAp5h7TdfjvkmNAaHd/8o
	OlOuHsoVrjcugs1ybNzmOlZN1JmwGmVFty+eCO8xVX/J2sVgLAvDisNMuUgOuhNajqTGt6mZDpj
	gZgBwNU/jSUOaJ4fQEq1O31KrRRSmqhUAyLzkQNd1U8Ob+w5UurrXv+Ri1J8VOj4D80nlO3xDTr
	oNfIsLG2WNEPrZXtLfCcO9psCXM0k4oBhth+ngr9fr+LqAA/InRPjFHHHqv3o2WLC31k4qoG/Ak
	X6t9CURWTzMECS5ZP8/Dz1jM6/fhaFn4No6OhrBgJSBq6nCGdv7edlx2tJUKld3tSMPYcj8htAc
	fhTyhdZBxmkikkqzO7UA3d/k2fEnDm9wec4tRldGfI/dNAX1sFgXQv31uZyIFzRme9x3q5YEU5V
	u7+0kXSw4v44RatPngQgfvsc+THm5TnAiiC61WiKHqaGaPeI2hAyPBxuiqjhf6SzuIQKI5HeVqS
	fJfgxZOJilNGMRX0eOt/U1zj7w==
X-Received: by 2002:a05:6a00:14cc:b0:8a0:681a:8f4a with SMTP id d2e1a72fcca58-8c87d8070b0mr40151727b3a.56.1796256482924;
        Wed, 02 Dec 2026 16:08:02 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8c872e45756sm22816059b3a.27.2026.12.02.16.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:02 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Kevin Hilman <khilman@deeprootsystems.com>, 
 "G, Manjunath Kondaiah" <manjugk@ti.com>, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261126101947.28547-2-fourier.thomas@gmail.com>
References: <20261126101947.28547-2-fourier.thomas@gmail.com>
Subject: Re: [PATCH] ARM: omap1: Fix request_irq() leak
Message-Id: <179625648195.815688.11970076953705188740.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:01 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_160804_804998_3292CE00 
X-CRM114-Status: UNSURE (   9.27  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 26 Nov 2026 11:19:44 +0100, Thomas Fourier wrote:
> omap_system_dma_probe() requests one IRQ per channel with request_irq().
> If an error occurs afterwards, probe returns without freeing the
> requested IRQs. As dma_chan is allocated with devm_kcalloc, it is freed
> if probe() fails. If one of the allocated IRQ is called, it dereferences
> dma_chan causing a use after free.
> 
> Use devm_request_irq() to make cleanup automatic.
> 
> [...]

Applied, thanks!

[1/1] ARM: omap1: Fix request_irq() leak
      commit: 7c518e39a057d558f2525b34592445e43ccb711d

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>


