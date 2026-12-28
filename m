Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A60606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 19:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mxC7xMKv;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IXTr3v+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=; b=mxC7xMKvMsbjqSgbFNk/ihez9d
	CeeXbFRRc9ZEXvaoxhllR2yjqWCmEzdk+txQs8O0sHULu0wMQ9tkk0zwlyyt3+5V36f/4t2Equ5IS
	xNRhVwRPTegZzwOIb7307ovaq6gSaR+Ru0Fk8tZ5o/HW2D4YWHYBLAGiDb2eXloV7qrIeY9hQYffo
	/BGmrsy69iiWXYHbz6sfT2lFpT7llHbMrANcpkfNuQ9jiZBXA/ZQpgiL71w8e3P8tmjxcu+QVB2Io
	oibN8bLtwULQANknpt7q1EBDGqX5DcZq8Jt0FIhb3Qv0fIUTLcaR5jO3JhmzWnBjIXK74oi005Jht
	sgS62FvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGSp-00000002mh6-24to;
	Mon, 28 Dec 2026 19:32:59 +0000
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGSn-00000002mgM-1ARH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 19:32:58 +0000
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b8fd3018cbso47538547b3.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 11:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486376; cv=none;
        d=google.com; s=arc-20260327;
        b=Ency+ehwqu1HAhBG8yc0dJ4J3F+qVwPIGrMRs9LVRdDaKR2M6eOtRLegw0qkNa89l3
         9sya0RiMsR52NUddcLlQih+CErfeNbbV80GbwaX0LVPpLY3GxyDgDPwFTUWB2f1sQ9Ll
         65x6q/ieZGGpkFq7xN7R5ck7fzZTWiegKz7IN/zxbiNkiBUkitoVdLeVuTSVUHCMkCzN
         tWbQGfVYkOxTbDphY93bq0NDTZjMlYwoCWXkyrXNui63GFfHbjwQwXrmf8GfeOGXLrd/
         6MreivhxNztNaqGdWhV0Fj9MIHiFlKmMD5mAgHl/2aP799lc90GWR7+Xk3dTjDl6M/ks
         nvCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        fh=IzNEUAtlXCgxQjiX8XEhBrIbqzoXaT5VDckRmRia7O0=;
        b=MLP2PVB+axoCgQdLYAKiX1jn+AXv5RGbm5RmsHogggdhvOueh4+wqYWATxT4CiHM2R
         nrld2xFugquPF8Xy44gBTaFSVSiWWQHzHCHXvscH9e2dO/zSLVM+u6lGXzhlV+/HOb5i
         uhJ3j8m/7lxWPIfG47T9AlqLKRSQ4Fsnl1NUYVGKA1HQ3XQOoKwUaeHGJFcuseV7vqFA
         JekCMM1ICEVnMEfNWe94oIm3eniGZWLBRfqZoUeiHL82/wZ3Mugok7mpuXABV5DTbMeT
         kNuPodGlNfVV8ynrHV78HDysg3kZ2eKZV9PSvy3m+rB335Dv0GQz5uyonskbBR9QITII
         kSTA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486376; x=1799091176; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=IXTr3v+WquGQuh5qfOj0Ea73rwgwn0W4ST9tuCq0LJFWNF6vY4Th/dsZw5OPIp7ET3
         q1stF7XIWEDrZmMnSkd3ML2zUmghoMFj0Mp+stL/MQfzctx6hG/rSZ/46ki56dHiuAQN
         QZzwVmycTGqh1iBtWq4PQDEKFJLXu4eTAGHIfSkcrcugSi743MZzNc63S5byb1efWhwa
         PcqrOGg4r8i3vMd4KYwuVxi620oJxEovnbCde4KE9L2IZnBkdw5vg1seK2fBXyJ+CcVm
         eGHBHEVA7oZPEifxhraIZeuU95Hmgp0kF8xyD+8FFCRQG3i2cuK3hWU1CSQeMc5y/SUV
         jSDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486376; x=1799091176;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=aswIks8X8BMkYl93is/NZaxjaxXz55fnbWg8mZXqmZB9YB4iFkGBSTzP+rgbWJYk8b
         8rzd5Bji7yU7hybb1vR/8pnQaLQTRPCdXlCYBVYn7VIbQgyKQFs4RcgvonZG8Dllblpf
         UnSsytaVvk8vAQnGjsUWK+sJfvFZfiDnGXWAWYYolac4VhCV+cZZMGxfZDNpnjrzrgTS
         zsaJ9leM4MGhNhK29Ij01FDSFiCeArKfZe7SntP7Ern1iwyIWhEVfCsC6HsTiz9V5TIw
         mLSIqQYw7Fxk3odV8wuSfXe2wcA8ePjT47c9ZQtVNUlsDsJQZ8jSiWaK0WOWvgtX9/L8
         7HiQ==
X-Forwarded-Encrypted: i=1; AL+hErG5WK3SX6dK/klTMUnxXmGpf1rb8CdEqwEvZoDBWvlGH2CdiI/GVg2Cnlf9qtF5o/7jnOTSaWlw9dOLaX1Pi1M4@lists.infradead.org
X-Gm-Message-State: AB4q+uFUD1fZ4GXfrz6nD5aWUKm7MLhy1GMwz75fb/PYHZ7DbH0D8GD9
	BLsBYT1ad3s82s9ZemW/ry2cBc0B7cYDEm8RKc12OgclvVgFXhYTGqSFd0uR+07GzRwsMBkLrG3
	o2Aoo0fvR7RIBc78UmPplSAvmaxELqtVGDZRTTkX+3g==
X-Gm-Gg: AZFdTZc9P3Phe8X9MgLyQM5btYm/KBiHnPU6uj3drutjYT3boO/+aeTIvQMdY2OaebA
	y/atk9MEGrOqyUvYpJFo9xcYxx9zJlx5ejV4eNHfZi1x4Pl2HNonVNWvDgwxwjO2AvWOo61JvNA
	Gce9zth57LV6w386VXp/iEO+9kOsjol2Ke5vv9PZ8ZY0m4Mp4SLT/vpQXeLrO6SIztU/QwN6OMl
	6Nmizaq+Z4q/pjWMAetDndaFKsmA7D4CKyPc0JBbRajQH9yDcMQrJctS5gfT5z8hJEI69IWenb+
	xuYHVWqAI888b77hlMvtWjm+R+Bm68dAttyEr6mTmwWehdLY4Bs8+QcTtNUAamM5Yk7WmHOW97t
	1Rxu0pVRoeNVwdGB9Ren6tLjLziE3EeodFAIkcWoya1KAkiK8HINMQONBveU6SU48SIHd1Rhgmv
	XnZCRlu44hbA/zklA=
X-Received: by 2002:a05:690c:e147:10b0:8b9:2e8a:dca with SMTP id
 00721157ae682-8b92e8a12a6mr34154877b3.32.1798486376119; Mon, 28 Dec 2026
 11:32:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:32:20 -0400
X-Gm-Features: Aa3M54oCvsp565dsw2Z4UqhMOSzKiN83hyKZH5YOy5c_69Vb7HO_oKLR2nPHa_4
Message-ID: <CAPGwodo1_VH4ttKz01kQwXF1sA_NeTJu6tp2ybsd+DiJzA0mnQ@mail.gmail.com>
Subject: Re: [PATCH v19 0/7] accel/rocket: RK3576 NPU (RKNN) enablement
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_113257_324881_EC34E023 
X-CRM114-Status: UNSURE (   7.90  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 01:30, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> This series adds RK3576 NPU (RKNN) support to the mainline rocket
> driver.

Tomeu, pending any final comments from your side, I think this series is ready.

Thanks Jiaxing!

