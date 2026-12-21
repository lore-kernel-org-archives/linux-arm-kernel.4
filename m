Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F089606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oVORCycZ;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=IB2DF8oC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=; b=oVORCycZB5WZzZ
	zErlX088MIaDg/PP0rhe3oLV2l3V7uUaDBEig6wncn++bPb3E+pvtoG91zrwLy5fZhvNQ/UURUsGV
	7D0ceo77YOqxJ1T0TDOneUYSO/j/Cha/PMCfr29W0OqOt25F2ZXrDohYMfwSRyHEN0cirgYeYVveL
	BtkVwO1nURhArgJg5lqBV/hFMKEyvB5GkxbA1tBT0JhRu6nUeznfxpTz7ZAhebguik5du2/2jyU3g
	/YqeuY9pRHrQtGDn/GSJ1wkRmhguUNgLtWW0yD6CbjT6UMkSW6p5RdrMQGDi48sK+h0r2M6LAdlLF
	goEC+spQ8g/NaAkSImMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb8h-00000007nfQ-40JB;
	Mon, 21 Dec 2026 11:01:11 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb8f-00000007neO-0Ry3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:01:11 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5285788c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797850868; x=1798455668; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
        b=IB2DF8oCij2JloYzkD2ouZRRbO3wiaVNwWco6pY5soVPeUOLu8HZGDZ4MklXL0QxnQ
         zYPFonMpTl8FZbzOE9KnwU/uT5DnJ6/0mkp780EcJPZYpeEg8OuIKflRWjaYN/gTjaE9
         reUdTikQPeOnLMPmxIjvazesr+zTB6BpQgQ90=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850868; x=1798455668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
        b=mIUzIWV+zxy6UN/gtQUEUF9UHRplzsZ0+yD+j4t4MAsx2WeSUUEAOJaSrCFfJ5Rj2M
         sZfosxJSmCVxAsSelrq8+dt6j+Cd4VEa0BpVO39CAXUBYJ7nhd3qrZnS7L//kbRjW/38
         eNl9wetmNWTrJFYkaoDiDMVscTMESd/vnTonY+SkAnFDc8JHtfB0OMYAJrF2XFl+Mhmm
         GKUJvhemI6GxDrHk70DkofpKCpjnMV98yc5IGClDrmCovNmRw1y7fxqXpWtMk0+UpH8N
         DRsHxSD4WqXgsXh57ncddDn0tX0ReFZ0sMhF7SmBvVkzpt7uMPmUiiTk9zWiQbWZOvkx
         wnag==
X-Forwarded-Encrypted: i=1; AL+hErE0i7AbPDwPIDMa0p4orRbNH7+5Fmq+L76K1LVxoPgsyQvueFZuFqP+fUPh0HYp8EZJhU+oe7OUWXo4lHHDG/iL@lists.infradead.org
X-Gm-Message-State: AB4q+uE7jiyVgZlWxIAeKIm55qNccjWA6vYe7OWw9GQ38nLmWzK4vj41
	8Kqw09VfQAlhhrAG4jEAHnzE81KQKtC7G3N6VaHxd8VNO6EUy3L/myRt6xS89jM37Ec=
X-Gm-Gg: AZFdTZdMEnru4/haY1Djni1b/WB1XvC6js5R+4/OWC/hsdGoVMJYXojgiBJ1sUfFCLH
	vbvLWw+ipAxE/1yrzsN10HBCAiJW3yp1+Y1M15/bqNF2SrmXqLi+nilWrzjpF09B3QasclHuOve
	iw3RYJsLCtXsChHk5AqNRkAZld47opxDHnmUCHecGxaSEyZIzvQrbevz+5KzAwRcJj/yLAGxOz5
	fUzmrEngRCi7Yj7vm9Ry2tZilZlozHX33zEyIMLC9CArDsqWM+sb1Au3EyXRBRw5kOPZhJFiQ3G
	oPypisHIdlmywHl+fHiyEJlL50+0u3HudSa14PRMruydpUnD6J/b/+qJSHBSOyFvvRgdaUjggZt
	jBR7jV7gNU8Rs6Dnowa300EYGK819fhy5LzY77Cuy89qCbD6qSKSnmv2Oe8R6wjSaM5pCPIF+NT
	xDsT1Hn3LRuyIky+xKhB9Qxggacl9Bw1TYKCKU5wgZN+NAPmVEH9314u1gTMiz6fiV1vaaJ/sTl
	aaMDemLyTwvDgNg9scdpe+/atX/pKOTiVXIByXo+XGmsPiiDmJtihEZiKedQYdpqhWFtx6F/+5q
	Tp2hWeo7EaCuakAb/ZInUcpEN8Ztd4Vhqlp482mqq9bURIurlhzOXGGl+8hEZ3S3k1ySQHASkhn
	yRE4SnjR2fgaOv8frXeDDdbK5qiJcmLRQQw==
X-Received: by 2002:a05:701a:8155:20b0:1bf:6d99:e6f7 with SMTP id a92af1059eb24-1c14ecb6114mr6581355c88.9.1797850867842;
        Mon, 21 Dec 2026 03:01:07 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm12909219c88.4.2026.12.21.03.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:01:07 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Midgy BALON <midgy971@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v9 00/13] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 20:00:33 +0900
Message-ID: <20261221110033.22844-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com> <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_030109_587572_968ACA77 
X-CRM114-Status: GOOD (  12.88  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Midgy,

I tested the accel/rocket patches (05-12) on a ROCK 5B+ (RK3588), built
as a module for a 7.2 kernel and compared with the v7.4-rc4 driver built
the same way. Two problems showed up.

09/13: rocket_core_detach_vm() leaks a runtime PM reference.

	pm_held = pm_runtime_get_sync(core->dev) == 0;

pm_runtime_get_sync() returns 1 when the device is already active, and
it has taken a reference then too, so the put is skipped. After one
inference and close() the usage count stays at 1 on each core that had
the VM attached and those cores never suspend again; every further run
adds one. With pm_runtime_resume_and_get() in that line the count goes
back to 0 and the cores suspend.

11/13: the error path of rocket_ioctl_create_bo() oopses.

	err:
		rocket_vm_put(rkt_obj->vm);
		rkt_obj->vm = NULL;
		drm_gem_object_put(gem_obj);

drm_gem_object_put() now ends in rocket_gem_bo_free(), which
dereferences bo->vm and undoes a mapping that was never made. I hit it
through the -EAGAIN of 08/13, with a reset pending:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  pc : rocket_gem_bo_free+0x3c/0x140 [rocket]
  Call trace:
   rocket_gem_bo_free+0x3c/0x140 [rocket] (P)
   drm_gem_object_free+0x24/0x40
   rocket_ioctl_create_bo+0x2ec/0x398 [rocket]
   drm_ioctl_kernel+0xc8/0x138

The task dies with reset_lock held, so every later create_bo, BO free
and reset blocks until a reboot.

11/13 also does not apply as posted: the rocket_device.c hunk header
says "@@ -28,7 +29,7 @@" but the hunk adds two lines ("corrupt patch at
line 29").

The rest worked here. Recovery from 93 forced job timeouts is clean, the
iommu.c:157 WARNING that the v7.4-rc4 driver gives from rocket_reset()
when clients are killed in the middle of a job is gone, and 12/13
returns -EINVAL/-EFAULT for invalid jobs where v7.4-rc4 returns 0.

Thanks,
Sidong

