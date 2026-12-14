Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E469B606A691
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q/2qB2uW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jk03Aa6I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=; b=q/2qB2uWxsfJbl
	qUYi8wXudYHC8G5C6ERoLM2Tbsh2DJdyxcRoVoU5081sOQShU/O24WjISMaC/oYTRFp2bB6zlkNV7
	XNyEOXoYPYFZLTgL6bz54b2RIa5UhONMpY7LSUgKt09ioh6UFPUGM3lDu/oy/CWdPcNBzuiN98ssp
	kjhWLddKiEwGJzUQRHu4VPHB48RMGo1XUu97XDB/zku1wNXYAkH+ox80sIkJpiOoJJqP6mZ+Ff75V
	kqLvcmr+3TAD3o43iQkKWz9oba8lCnWiMYALXqDuY+jr2EMo9DYqi5/bijXIJl8cyD7xwqZJLDq1f
	4cyzdNCDY9WF9ZKdEpsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5EV-00000007UCv-20ck;
	Mon, 14 Dec 2026 12:32:47 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ES-00000007UAu-2HCn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:46 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-386bd881d39so7095046eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 04:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251564; x=1797856364; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=;
        b=Jk03Aa6IVhZTK8AiWfKqrO+AFiRZocNQjW59pEwTnhc61uj4NlOjqzTK55K5dMATOZ
         /fr6Qagax3yP8bvLSLYhZ17+DFsBepISuB7Z+rYnFtBMxDaqj0Or9ENPyDQw40bX7uPz
         dAKY/GONpW8Iei/x3MtXrJBGHvjq0m7iYBoRwSs2jp/XzneHHVl6uJL/IufVjr50mHOS
         EgMcO8jzedUZ22jKNFSd8JvL5XFOY6DJJSs7UqmWSxgFKPTU8R/2UHVsc+hcmgJKwFTF
         4Mp2chGEW9l+trjBkPXZVE/1Dxypp5gyXYzm2xLTjFthNizNMCYFMOR4s7yalmy0d72B
         nCCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251564; x=1797856364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7I6w30zjsKSupxoqI90eQ4XPRjyZozndAWsrQ4lnek=;
        b=Mck7nUdJ/KGZfUw+Vtd4yBlLAKBoBzQh6OHqeF6HH44K9LZkAQEIDr5R30T4ZfeqpC
         PX/Y2oNftK7Dz6rVirWM6LndKftqcaZ2gWax4tM8Ug/GIbhNTDWFIn/na/ndTZLmnzBf
         ZRHWCnGc64Q8E5nNdP9OIV0JSnhZunKe+NbO1/DRwDkIFhghNkyFPowCAVWeACNaQBR5
         axF75ayTrli6/QRVBzNbpr7fy3OxF9BobT9keTO6+PvmsIyVTuRQKNR369pBreoRPYZs
         Kz4YL5dle4eRAgaMAHB3ikuSvCfdJv/ppSOrZJtiyCnqAMidlTLDDdPIzXIy/d94m2hG
         26kg==
X-Forwarded-Encrypted: i=1; AL+hErFgAJzAEVQ20lZC4KdjW14jfLtr8HvipUMKgcSEdwYCItg2ynwbRkSwa+lkQ/qb8QQ8Mf3bGE/zE60jevMJ1EXo@lists.infradead.org
X-Gm-Message-State: AB4q+uFGysgOrL9TTjwCc1H+EKxvnowz9xoUaXU5Gsa2ERmnDv8S8nqT
	UbIGTFM0XlH2gctvCwvKCLb1QzjcQhaxI0YF1J7dqWKOrTwe0N1df/DN
X-Gm-Gg: AZFdTZce5JrTwF9fF4un1M2AGfyAXncWjXreKroC12Wn2GO2rMWoFqbuOVNfQO7GfdK
	jMPrJmUi1NZGU84AG5SkBWt1FAIe5tSkuDsJTCaLS2LkERKPkMg5x5UZ7ZN/aUXnw2/svWmKs0r
	xC6ijO2IR7AIsgA6wwvfMGz6IoDksgT3ac9a5aKSbt6iXN2D4qszU0CAw+eYdGzsxU3AtwCa+Ze
	fwx6ZTuYWVmtOCmdIwrtfqTcHG1x43V4K3k22O3EYzQfKnydCP/r00dCkW8PqSEbQdoKjiBbqYP
	jqeIq230UcNCr+b4LzqohXuRH1NUYrmyTNrJ4ShnUsJuZkaibU21pZB+BsT5yKSr3ZHocuo+Jdq
	rfAFUmWR4hmqijIVDFRSaP3VJko9+i/6nON7T3Zb3k4JKXAy4a9JSgG2/INgRXwbNuW3nVQz5mj
	W6N6wK8aOyIXOuI1RBP6UxSNVjGYataqZhiN74uWz/6GA3WU8XgGkhBe2/AjsSvq1Zt6eDjaobV
	nqyKf92jIc9qC7pqrGV1cyQtb8d3Be83yF3JVfU6R8yrvqt6jKAEUG2nl+HgX7Z8SVXs+QX7lF3
	WDBJvV9u/4fmqVBLLOvx/pVdWpRoFcG6pA8s8ylvnKwFrZiVjXB3bS/qe6MN2SSOOxhCKpC6NsY
	=
X-Received: by 2002:a05:7300:8cac:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-389fc95355emr7129485eec.26.1797251563295;
        Mon, 14 Dec 2026 04:32:43 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:42 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/11] accel/rocket: DVFS for the RK3588 NPU
Date: Mon, 14 Dec 2026 12:32:26 +0000
Message-ID: <20261214123230.1896182-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-1-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043244_603480_4C028C4A 
X-CRM114-Status: GOOD (  18.32  )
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

Hi Igor,

I ran the series on an RK3588 laptop (YourLand CodeBook, all three NPU
cores enabled, vdd_npu_s0 on an RK806) with mainline TF-A v2.16.0 as
BL31. Tested-by tags go in replies to 7, 8 and 9, the patches whose
behaviour the runs below cover; details here, with data for your Q2
and Q3.

Base: v7.4-rc6 (292ac9b693fa), where 1, 2, 3 and 5 are already in, in
some form. 4 and 9 needed hunks moved by hand, as rocket moved under
them since drm-misc-next 8ef59ee79407:

- 4: rocket_open() now calls rocket_vm_create() (was the IOMMU domain);
  the probe error path keeps devres_release_group(); rocket_job_open()
  already keeps its list in rocket_priv->scheds and frees it on close,
  so the n < 2 kfree() was dropped. Not exercised beyond rmmod and
  insmod, so no tag on it.
- 9: rocket_devfreq_record_idle() in rocket_job_handle_irq() went under
  job_lock, after the stop that now sits there, and in rocket_reset()
  before iommu_detach_group().

The rest applied as posted, rocket built as a module. On top, for this
board only, I deleted the 900 MHz and 1 GHz OPPs: a laptop's cooling,
and 750 mV is what the rail ran at before the series.

User space: Mesa 26.3.1 Teflon, LiteRT 2.4.1, MobileNetV1 quant 224
(Grace Hopper) and SSDLite MobileDet (COCO, QAT), one process; times
are the median per inference. The CRU selector (CLKSEL_CON74 bit 0)
read through /dev/mem in the middle of each run, as in your cover.

Pinned OPPs (userspace governor):

  OPP       CLKSEL_CON74  vdd_npu_s0  MobileNetV1  MobileDet
  200 MHz   GPLL          700 mV      13.46 ms     39.06 ms
  400 MHz   PVTPLL        700 mV       8.47 ms     24.99 ms
  600 MHz   PVTPLL        700 mV       7.20 ms     21.68 ms
  800 MHz   PVTPLL        750 mV       6.79 ms     20.37 ms

The same top class (military uniform, 230/255) and the same 12
detections above 0.5 at every OPP.

simple_ondemand:

- Three processes, 5 bursts of 3 x 800 inferences: 600-800 MHz on the
  PVTPLL within 3 s, all three cores active, about 7.5 ms per
  inference each (some 395 a second together); idle, back to 200 MHz
  on GPLL at 700 mV with all three cores runtime-suspended; then up
  again. Five full cycles, same output, no SError, no reset.
- One process, 10 bursts of 1000 MobileNet inferences: it stayed at
  200 MHz throughout, while your cover had one client at 232 a second
  under the governor. On Q2, maybe the reason: here one process's
  jobs alternate between two cores (12943 and 12900 interrupts on
  cores 0 and 1 over 600 inferences, none on core 2), so with the
  maximum over the cores each one shows about half of what the NPU
  does. That's inferred: this build has no dynamic debug, so I
  couldn't read the busy ratio devfreq saw.
- rmmod with the clock pinned at 800 MHz and the cores active: clean,
  CON74 back on GPLL, scmi_clk_npu 200 MHz, 700 mV. insmod again binds
  all three cores and runs at 200 MHz.

Nothing from the kernel in any of it, and the board's serial console
logged no reset. The cooling device registers (devfreq-fdab0000.npu);
the NPU zone read 31.5 C after the pinned runs (trips not checked).

Two observations from before the series, with Rockchip's NPU driver
(an out-of-tree port) on the same board and firmware:

- On Q3: with no driver bound, scmi_clk_npu reads 750 MHz at boot on
  this firmware, not GPLL's 198 MHz, so here the firmware leaves the
  NPU on the PVTPLL. That driver, asked for 800 MHz from the DT (read
  back 750 MHz), reset the board at insmod, with nothing in the
  journal (no console captured that day). Rocket powers the islands
  after assigned-clock-rates has set 200 MHz, so on this firmware the
  property looks needed. I haven't booted Rocket without it.
- Powering the islands down on the PVTPLL also reset the SoC. The
  driver set 400 MHz with the NPU powered and the NPU ran; after the
  probe, when the driver powered it off, the console showed nothing
  more from Linux, only the next boot's DDR training. Once that driver
  put the clock back to 200 MHz before each power-off, 400 to 800 MHz
  ran with no reset. 8's message and comments give the power-up
  failure as the reason; here the power-down needs it as much, and it
  is 9 holding every core while raised that keeps the other cores'
  islands from going down on the PVTPLL before the last one restores
  the rate. Maybe worth naming in 8 or 9. Not tested: whether one
  island alone going down triggers it (that driver powered off all
  three).

Not tested: 900 MHz and 1 GHz, thermal throttling, system suspend, the
shutdown hook and kexec, unbinding single cores, RK3576.

Thanks,
Weihong

