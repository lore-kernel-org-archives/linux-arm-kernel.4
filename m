Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ED6606A689
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=McdLCHlq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWdtih4v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=; b=McdLCHlq9d6o1E
	GUXO9E4l53470aGSCQtUZNIq6c9XqxAsdytIgFcsfHxxIerWikG7GqlfLo7kbD6Sab5GjLOYcEunp
	1kVsgB92qBdrsVPe3u9gyO2aWTqQRuDGbSRXA+2/OFQOz35BQcL6H2XjLP7KHTgwjn/kY5TNTrik1
	bS7G83lDkRnX1QqUZL+aJkJX29LNfpjOp6MV3OYbp7lFUm0LkPpfsXFcHWgbO72S1q4B8yJy/ru1E
	VMVeOgX6nfJnB6Q65LSVYvbMKYaguRYZPVszeBVsquNkj5npbHpls3gZxpGPKtoRtAzObigmzTATE
	z+SDAAb8yys7HkXWZi+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2vw-0000000B5YB-31N9;
	Tue, 22 Dec 2026 16:41:52 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2vu-0000000B5X1-0MtB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:41:51 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38d01d7e090so380680eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957708; x=1798562508; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=;
        b=WWdtih4vhN0Gi+B/PDRamtIt5vsd65hplGPf0jKsfu8bpl0AvHr1AcH3hsgidgsnr6
         oNTRHfmzhEQWo737vhZsBlC5pLvZGtT4sZvHBhrRhFUaJ0NPyQaU9V8DjdZJzOiNY7yW
         Onjo4gM9u2iVJeQ1hSm1HWaUP0wP/pOVwr4kpy+ewGLYUMfbMAn0buNGut/CeuQi2DLr
         DVBCAN9OLi2Cexz08bWeVhEeQET/k5y22QOmDhzPzaP6KMGBv3ad93OWEMJPSBzYrdNo
         btcTskmIMY6Flug163q+j3MHcXWe9ONIOwVKDSV4AwUc+tLoRXy2Klgdm9MqvUNy5v2e
         O0Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957708; x=1798562508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=;
        b=UHpUjwW687lBN4o9gN6pGhf4+Pg4sq/KN6x9MFyC9xXwUe/nnHGvP6TfYcXiwEGNJr
         c61Uj3mN62WwO8mf5M7fjyGXSGnngVx9Xxkkf8wwFMdawIeEeenYFzfiNUbDjrY+wY0B
         p0ECTHFwhliENhGq207ssL5pqu/wGLxV6YtUE/MvyNnFQCIoJsbjP7jmpiQqMFj6YiO3
         ZqLAtGezj/UuttZud+NILDTPnPFgAC6cpXKdGBL1W8oph1acXvx3oT9gpSphUsPK9qlK
         Hdb9ZbZ2R1nR7IllnklRnzfXzUek+qKr13vGe+pA1PMqfHDu19DOvvhBzh3V+/FwLtuo
         X6sQ==
X-Forwarded-Encrypted: i=1; AL+hErG28OTwBc0R0Hz7L+3My/h9vbTN0hPX7GRMaade0/uudI6YFRG0etwQZPAC3hCYJH8c7zPUd2kHQrAk1Idn3bDV@lists.infradead.org
X-Gm-Message-State: AB4q+uHYdPpLmvTpLT978wCaslkpa0UkSbFuTmWYDXiX/GMIF1S86huZ
	OgHpYxnNiWKhsFkwShjtD6uCSRdSwTQrHpZJgdpS/BwyF1pQK0KnONeJYsmqEUCq
X-Gm-Gg: AZFdTZfgdey7Pzw8bO/ApuYgpxlaIjRR7XVVVa0LCaxj6OMWNQgvPx9NfLxhXNrZ721
	zYXyhRLi91EDuBuxLWscvCLv0/3XrFHLRxSkNXrGpk7YDxfqFBZBk/IAzeWqAezCAtOmGc3W3aH
	84BS8sOszGei4tTaRRyKTzxVL/CiTEnf+2/SPvozicI86VKyqlBhe+APVeF7U7DO1d5dOn6N+i7
	t5kJLxcKy+QU6uHs649cPIpIJ3waXsPaMZMzkEuB+fUweK/eOYW5Pd+1VwMQTDQ8Zg0PFaekaR+
	iLzbo1eHbZPVNSuq3Chk9Lk2xE5Fdt4DC1W1dWQy8W/VzCVPhGW+lVnr9OH8i4TSbVDGOj+MFuP
	lnwCRy5aq1dl9hX/KfxBpUoswmmUT9ugUDVCYKnzI2d34/TUBM3kG4L7Ktly6h3iKc6nsc6aQcE
	O8RKRNw/S/g7rxWJ2u+s7ULnhO++2FUZcdoz+GsFeTz4wYXln5k9ETnjFyfgd0BmrhoD+0YI4dc
	q9avsiJENbKWxu18LnJbydBOED4OanZUxrYecDsWGLdCbiPJj2VU55gTEPLyWWjiNHJv5Rk1fO/
	u+bFQYXGrWGIyuwKjSX8VzTcLD+30CXEXll7E1liFcwjeUXk5fDvSbMP4hdpNDV07XXAqcJq03C
	kt7h+IfA6bFl3PivC0Ggt
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr4366202eec.6.1797957708437;
        Tue, 22 Dec 2026 08:41:48 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm36323651eec.19.2026.12.22.08.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:41:47 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>
Subject: Re: [PATCH v13 00/08] RK3568 NPU support for the rocket accelerator (driver series)
Date: Tue, 22 Dec 2026 16:41:25 +0000
Message-ID: <20261222164127.127623-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_084150_122246_61A45C31 
X-CRM114-Status: GOOD (  18.83  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:44:25PM +0100, Midgy BALON wrote:
> v13 of the RK3568 NPU support for the mainline rocket accelerator.
>
> This series contains ONLY driver code (drivers/accel/rocket +
> drivers/iommu); drivers do not depend on DTS.

Hi Midgy,

I tried 01-07 on RK3588 (YourLand CodeBook), as for v8 and v9: rocket.ko
built from v7.4-rc6's drivers/accel/rocket with the patches applied, as
a module for my CodeBook kernel (rc6 plus board patches). The whole set
applies cleanly and builds with W=1 without warnings. Two problems:

1. Bisect: as sashiko noted on 03, 03 doesn't build on its own; its
   rocket_postclose() hunk takes rdev->reset_lock, which comes with 04:

   rocket_drv.c:140:34: error: 'struct rocket_device' has no member named 'reset_lock'

   With 01-04, modpost stops on rocket_core_detach_vm(), defined in 05:

   ERROR: modpost: rocket.ko: symbol 'rocket_core_detach_vm' undefined!

2. With 01-07 the NPU interrupts get disabled 2-4 s after the module
   is loaded, at the first jobs:

   irq 106: nobody cared (try booting with the "irqpoll" option)
   ...
   handlers:
   [<...>] rk_iommu_irq
   [<...>] rocket_job_irq_handler [rocket] threaded [<...>] rocket_job_irq_handler_thread [rocket]
   Disabling IRQ #106

   and the same for 107 (core 1) about 5 s later. After that jobs
   complete very slowly, with the odd "NPU job timed out":
   mobilenet_v1_1.0_224_quant with Mesa 26.3.2 Teflon takes 4.47 s per
   inference instead of 13.4 ms (results still right), and four of six
   tests from rknpu2_matmul_open (a userspace matmul library on the
   rocket UAPI) fail. It happened on both loads of the module. On the
   second, about 15 minutes later, jobs timed out back to back, then:

   rk_iommu fdab9000.iommu: FORCE_RESET command timed out
   WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x34/0x44
    iommu_detach_group+0x24/0x40
    rocket_core_detach_vm+0x78/0xec [rocket]
    rocket_reset.part.0+0xf4/0x148 [rocket]
    rocket_job_timedout+0xac/0xb0 [rocket]

   (the WARN 04's message describes), the nputop domain failed to go
   idle, and the kernel panicked on an SError (in drm_sched_run_job_work
   on the fdac0000.npu workqueue). rc6's rocket.ko, loaded before and
   between the two, ran the same tests cleanly on the same boot.

   Here each NPU interrupt is level-triggered and shared with the NPU's
   IOMMU, and the IRQ is requested IRQF_SHARED without IRQF_ONESHOT.
   04 moves the mask write out of the hard handler into the thread
   (rocket_job_handle_irq()) and adds two early returns:

   > +	if (atomic_read(&core->reset.pending))
   > +		return IRQ_NONE;
   > +
   > +	if (!pm_runtime_active(core->dev))
   > +		return IRQ_NONE;
   ...
   > -	rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
   > -
   >  	return IRQ_WAKE_THREAD;

   This looks like what sashiko's Critical on 04 describes (an IRQ storm
   with the mask moved to the thread). I haven't narrowed it down
   further.

Sidong's runtime PM fix in 05 works here: no core stayed active after
any of the tests, including the ones that failed.

Please drop my Tested-by from 05 for now: it was given on v8, and v13
as a whole doesn't survive these tests. I'll run the next version.

Thanks,
Weihong

