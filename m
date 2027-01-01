Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCB8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 09:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m49GJ1M7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLi3gWCX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=; b=m49GJ1M7J78nx0
	5CR9SwCxaerz+oTVK3z0zQXKhRhPCKqBqxk/IxoxYC2gAQUILCfoG3h9Vu3JUmu0YBXKH3R7BJZs/
	N8682E6BnnZ08jw9UB2Ya6VsVD1uKBCKrf7BGN32Xg+z77YXOODZrTO6PgVHKS81tsqKJGPG/u/FH
	pF+o0yl5JNkETH37YSMkuoffh26Pa10x04EJrNdmzsTxa6p9OajNU0aPlmm9zIXaamIxCijmkoEyD
	CkMesxm2biF8n2Etoy1NE7HVKcrDLTkFAWzJ8Pz576pUA1ihHrn3bNMG2s6uOvOmHC2Rktia7o0hH
	NMFh6/KoL1/HOMTDsfnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZ7z-000000013ce-0bgk;
	Fri, 01 Jan 2027 09:40:51 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZ7x-000000013c4-0Lsm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 09:40:50 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3282db206d3so15466556eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 01:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796448; x=1799401248; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=;
        b=fLi3gWCXDyekjwKOj8kUTcgZBtrKvwdjSXPUKF1hfcb3GjJfnNmGMaQp26G8alaFc7
         /MeFqSjrQX1pbO3L6/ky5YIQMkXQXZyihJXS5rNHYIhLVg4e0jBgPrmFsg2ZmewlBsfS
         BorfFo0sGRZdhT++2M8QBRmA8RqSXF6QX4+C0PTWQsz36L/rr6PrP4TAQAA3Mr6rZgc9
         A0PgBZcclJhFwo2JnURTpqcz7FqDduhoG26ZUExGPw+OkyAy+klzcuQ+0aO5En0W9Pox
         ReDUy35tEvClcbcn47LDYMmimx7xTDgjdMu5fSK2L5bI9M4B0Mc1dincoThkgMmfaqLh
         /cEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796448; x=1799401248;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=;
        b=P/rZXveHH7dIi6KopSkQiDA1ezL7GEW76w/SWrcJAAkOtO8S8AowJrDDhACJ6M7e/N
         7L4JDZ6qJmGw0eh9hLcsHYDaZ8fLj2RJ1raT9HR2aBV8Zqf/KJn8YLceoYbYQTrIbFf6
         gpTqpfM467zAd+4RRkXg68FqNRBZ1rJfxO2MbWnTT8Q+m24hEZS2q8BbzyPWtSzY7VXg
         +OmNRKzflg83kHqwWWQVqaE4sCg8fWGUMSf4kZZkm3lIpHo3zeVHr5th++K+sRrrM2nE
         Ca/sYvOa8+l5jol77Rq8iCH+C9vMfWFxcJGk5IwCiRS2tYRt17zCJBOT12x8KjfsIxYY
         DupA==
X-Forwarded-Encrypted: i=1; AL+hErGASt2zghA81RHpxuEH+QS8Kr9svVMJPDgytC7pMTJD5RxREnd2ckKe+EScZp+I8HAPB5SBKpsxVPFHbHgMb75u@lists.infradead.org
X-Gm-Message-State: AB4q+uF5PdqnsPiyuabfG9FBdJYl2cvoKos+pYAMp/GGZEDWfmWKoRAk
	TmJ9emlugSXC9OhnbmtF+4hrlD/qgoLNWXzwRsiGz0ShH2nXp+ckUzRF
X-Gm-Gg: AZFdTZd9evnmLvPG/wdYIgdqfJTwg8aqYZH79Mmzix9hLAB8YDiCvfNYHbtbqJebe1Q
	jYNVWtHOCgUOgly9Tb1rVm5Hhu3uiyVGUjmQyY++VseYsD7DRrmbgqWyUhNHNu41Rb463qnfdfX
	WR9OQmN5Br70vSXR6p2C5QyMuE+RLQr/p/qGqbi0sxjN8VI31xGpKZgsAqMDFS7cgH8j7XbDeAs
	CqrS84jZa8jSiZLyxKjRYAD4fhlGntvy7xSaMC7IfCUwH/Vs5lua9xs4uGXkuICYbn1Ey53+Zsp
	vF+KZ9dpIOfyJbxbhKUx34bzmyUDtPTZr+EvpkVazMvQ3JZrBr69knzpGHL89l5557pJb91WvAu
	jMByTFbVpi1B0hYZm7D9YRDNmt8yLFzyL9Mnr2Cu7ZeFRfFksbO4KFUBHK+2g3akS9ABY+TBvZQ
	XoqXmsj1BiitrCcGSubdSEH5T6+CF5QCKSyto3znbMjr7kaE+rAAUxlzFVySR40UdWqi3lv36fF
	aoz+ilyoJbPZdFxRNW0ugiHFlvcg87lF9Tyqxvo3avckUpjmOvdaPccGXd4Jx0Yj8xWmSuLH0AA
	Hi7Ona1nTSKa8GbFa80nwkJS5rMv3Y1BvC36ulSipcDwWhTGXGbm5Hbke+qmoUUeBVdsSwXPQqk
	LVhk=
X-Received: by 2002:a05:7300:538c:b0:38d:9c17:f085 with SMTP id 5a478bee46e88-38d9c17f51amr3843135eec.26.1798796447921;
        Fri, 01 Jan 2027 01:40:47 -0800 (PST)
Received: from sinistersix ([2402:a00:163:2ce9:e956:f84a:5439:4d87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm55086573eec.17.2027.01.01.01.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:40:47 -0800 (PST)
From: Shail Parmar <shailparmar26@gmail.com>
To: andy.yan@rock-chips.com,
	sebastian.reichel@collabora.com
Cc: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
	Daniel Stone <daniels@collabora.com>,
	Alexey Charkov <alchark@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com
Subject: Re: [PATCH RFC v2] drm/rockchip: vop2: Add clock rate mode check
Date: Fri,  1 Jan 2027 15:10:16 +0530
Message-ID: <20270101094016.590344-1-shailparmar26@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260409-vop2-clk-rate-check-v2-1-b207cfc427d7@collabora.com>
References: <20260409-vop2-clk-rate-check-v2-1-b207cfc427d7@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_014049_119357_3611E689 
X-CRM114-Status: UNSURE (   9.87  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy and Sebastian,

Thank you for the clarification.

I went through the RK3588 TRM V1.0, Part 2, particularly Sections 7.3.1,
7.3.6 and 7.6.1.7.

My understanding is that we need to distinguish the logical pixel rate
from the physical VOP DCLK. In dual channel MIPI operation, the hardware
clock relationships account for pixel parallelism, allowing the physical
DCLK to remain within its specified limit even when the logical pixel
rate is higher.

On my RK3588 setup running the Rockchip 6.1.75 BSP kernel, I tested
640×240 at 2000 FPS using dual channel MIPI DSI (left/right split).
To enable this mode, I temporarily relaxed the pixel rate check in
the VOP2 driver.

The logical pixel clock was 396 MHz, while the physical VP3 DCLK was
198 MHz. Both MIPI interfaces ran at the expected clock rate, and
both FPGA receivers passed the payload and framing checks during a
continuous 15 minute data transfer test.

One point I would appreciate clarification on is the VP3 specification
in Section 7.3.6, which lists a maximum pixel rate of 200M.

Does this 200M figure represent the maximum physical DCLK, or is it also
intended to constrain the aggregate logical pixel rate in dual channel
operation?

Thanks for your time.

Best regards,
Shail Parmar

