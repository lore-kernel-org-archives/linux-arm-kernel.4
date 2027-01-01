Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B93E606A693
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 15:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0SPYXTbc;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=i5S0lcGU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6kuYMIxyVG4cBAaH+rD08Eh7IVDKD2jXLSfifJwlMX0=; b=0SPYXTbcUVDhq6GUD/mv4Duy7N
	cvH6Zg9JdKWoCUWypfuEp5qyvYZ4dTl6A74lL2I+FNzyNcIUhotCeipDUFo/CVudgHieFMz7mSBrV
	s1jSkSgQmF7BGfuaozklGDhuN5k6n3t+hokASFzreS7avrDY+jlAZM6Cr5EpFr/0cv9EHCO5Kh317
	By55fWSBMyws7s+ogxBJmrnB2845GIHe8ReEDXUv42lb55lWBTmopjRhPfPpFNn07wYlW4n5ncXM9
	ZeXaMwcIBUnWAsxQlGosF96KiYYejxeAhonyjdYFWywe0R+lAyd3s0SMM2UlrquujlnA41UYq4zIA
	r/dOyi+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjesI-00000001dJJ-1XsM;
	Fri, 01 Jan 2027 15:49:02 +0000
Received: from smtp46.tsinghua.edu.cn ([101.6.4.70] helo=tsinghua.edu.cn)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjesF-00000001dHG-1qof
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 15:49:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=6kuYMIxyVG4cBAaH+rD08Eh7IVDKD2jXLS
	fifJwlMX0=; b=i5S0lcGUNO8TJb++f2jmLq0PpHcNa8p/vwl0IM39YiKb6oroTo
	zTRuxWa8WVgQWiR1ggDP7Un3IASW1q/L3qzqzanTcAVFjm8MKP1hBAAo/GlfSc2Q
	jRLrCvRMqLmeylDawXWSfgl615heLQaH6hpjlBsuNkFmAWdlNjMMwPk5M=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAHjbjiyjdrvW1kAA--.62709S2;
	Fri, 01 Jan 2027 23:48:50 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@oss.nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Amit Kucheria <amitk@kernel.org>,
	Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] thermal/drivers/imx: tz->lock deadlock when disabling alarm IRQ in imx_change_mode()
Date: Fri,  1 Jan 2027 23:48:49 +0800
Message-ID: <20270101154849.6278-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: yAQGZQAHjbjiyjdrvW1kAA--.62709S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw4fCFW3Wr1fuF1rtF1DKFg_yoW8tw1Dp3
	y3W3sayrWkXFsru3W8Cr48GFWqqr4jkay8Xr18Gw1fWw4Yk34fXFyFyF48tFy0kry3Ja12
	yFy5tr9YyF1DAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBEb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW5Ww
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j
	6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIx
	AIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07b7sjbUUUUU
	=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQETCWs204CAZQACsz
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_074859_870798_AE120FE9 
X-CRM114-Status: UNSURE (   5.12  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi maintainers,

A static concurrency/deadlock analysis tool flagged a potential deadlock
in drivers/thermal/imx_thermal.c (inspected on mainline commit
ec4bfec84a86), which we confirmed by manual inspection and reproduced in
QEMU. Because coordinating alarm IRQ synchronization touches hardirq,
threaded IRQ, mode changes, runtime PM, system suspend, and driver
removal without physical i.MX hardware available for testing, we are
reporting the issue first for your guidance.

Root Cause & Locking Cycle
--------------------------
Since commit 7f4957be0d5b ("thermal: Use mode helpers in drivers"),
thermal_zone_device_set_mode() holds tz->lock across the driver's
.change_mode callback (reachable via sysfs mode_store() and
imx_thermal_suspend() -> thermal_zone_device_disable()).

When switching to THERMAL_DEVICE_DISABLED, imx_change_mode() calls
disable_irq(data->irq), which waits in synchronize_irq(data->irq) for
any active threaded handler to complete. Concurrently,
imx_thermal_alarm_irq_thread() calls thermal_zone_device_update(),
which acquires tz->lock:

  thermal_zone_device_set_mode() [holds tz->lock]
    -> imx_change_mode(THERMAL_DEVICE_DISABLED)
      -> disable_irq(data->irq)
        -> synchronize_irq(data->irq) [waits for IRQ thread]

  imx_thermal_alarm_irq_thread() [threaded IRQ]
    -> thermal_zone_device_update(data->tz, ...)
      -> guard(thermal_zone)(tz) [blocks on tz->lock]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module raced thermal_zone_device_disable() against
imx_thermal_alarm_irq_thread(). Both tasks blocked in mutual wait across
our 4.5s watchdog window and produced blocked-task stack traces. No
physical NXP i.MX hardware was tested.

Design Question
---------------
Would the maintainers prefer switching imx_change_mode() to
disable_irq_nosync() with a lock serializing data->irq_enabled against
the primary hardirq handler imx_thermal_alarm_irq() (plus explicit
synchronize_irq() / disable_irq() outside tz->lock in suspend and
remove), or a different IRQ/PM lifecycle split?

Best regards,
Pei Wang


