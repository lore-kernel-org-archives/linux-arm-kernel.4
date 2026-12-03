Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD82606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4yR6zYN+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqRXN+XT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fcHKEpQ8d/bE82uNf/B3T/xARUwqZyVhLdS8EbRnxJc=; b=4yR6zYN+eo8OAnOX05eboe1CSy
	Kjn3FaTCELt+21PFzlpki4C4utraahUXLgy5jbSwTcELiRtTXXgy98vt35YJtrX9pgNhh8nzpVGdg
	WSNTnTVEqeTuJfkci3xdNxySjGdtTeiCEv7bjieLUFA9Hp9HruAkRkkmnZOra5YBlGM5kbJCC4HUM
	/myGLr794AnNFEWAqAKRof81x2IGD9lLZq96Vt878hNYcwLuGsD8AC+hiDCYhtn0lYnZm4TLx2cl1
	giFLCfmSzTmpsaGWbM3aIFeW5r5sxO9siL5SovFk38swq3O5yQK+JzBiw+/bVjFvtoDo4sGW3MjgQ
	lV9xdJGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Bj-0000000FD0W-0qYj;
	Thu, 03 Dec 2026 15:57:39 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Bd-0000000FCyn-0mla
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:57:37 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so16000586a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313451; x=1796918251; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcHKEpQ8d/bE82uNf/B3T/xARUwqZyVhLdS8EbRnxJc=;
        b=KqRXN+XT9lAn2Fvsx8aUnvae+1BimE9HxcbP0dBvBOKULDt9gxJHGoBMC/LBd6c/qt
         SNHFufKYZ7DkST+UUeWgl8u1OA56tp546X49f21czSsVTbAPzL77v+ptWmN9VER82S5U
         Qs1TlgKIewtGkpLiMskWPYMCic3+1EGAyX1rIRp/0O8qBrZAZsPmZTGowIRd6Staf/nb
         Ada9NscIuRczydMEgFjxIzmeQ+148x1LQvZmeIANmggTmIuffBXBUKr9xNUX+rt6ktMA
         uXEeWFIQOQ54Q3wF34l2ha6eHp9AObjg3rMBL+biab7jfskwDVRHzN1oPMWjiV7lJWhd
         g7uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313451; x=1796918251;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fcHKEpQ8d/bE82uNf/B3T/xARUwqZyVhLdS8EbRnxJc=;
        b=deQnShGUd1ex9z5+ZVOqDzyT2X/gnoMQ1ojsqFz4pRKY9q7nMBHFwUaoncHZce+a/o
         AcGK6OQApXtO9UWnjR0Qe6fFCYh06w2/obtSI/kxLLgs9YTTgknSWkWHfoPtI7lma6zK
         Ze+GQ2NqrLVUXmT8zBmK5KyJhq6PvuQzyywMwSBn9sWsX+IHy+jKfJ4ZqTm7AUvs6bpV
         3YD93iDveS6uWV2c2OHCler+udcP5xNjnHUHQcBJrSIJVGlkNTF2p6lv15KKXlemyOz3
         xiZGWcYDTjw7kR4eEuI+x8/iCmoyQjMMCM+yxBYeHqvaCrxiOk5S9tT98V1356kx+q4g
         qJgA==
X-Forwarded-Encrypted: i=1; AL+hErFYYXhDISt55oousx1i3GnNOg8poxzFTZgteb64PquiEn8oSzSbJ2HMoQLwksJj7TH5OszJoQ0dCVcQk71APGqK@lists.infradead.org
X-Gm-Message-State: APuU4Z8eGyRFUtPpftDMKaFS6PLzcxix7lkdj39QqwRo3fkVK5ZvIr1H
	SaMnWul64peqfJUCztb0nierv+L8xYcSsGFeEWOynk4oUvEoJiaaWvqRfjTj6Agh/0qfZQ==
X-Gm-Gg: AZFdTZcgUsOiJvC26Ps455kbTFpzR02nwFIxR9tSdHABe1hKjq0vGUSLlQWBlgs1GEt
	QIxccrYZnd3O7As6012asMYuCf/Yx4IHjy1on24DVDdcctvTSDkE9oFKv5EwYa4nTsDKYrsIEBo
	2tNApG1Fp1dZTL2wQAhd3jL7nrRu69IaDPCTuv0K5Zi1ZssUG0DPzdeIr41+fT4QOD3k4lZ1bLM
	+2jy4MoEi5rJidlKZNjV+W4O8DYnknyOvVtcKY2bQPBepJq59Un/C/PTzAPP/6sXio4PzxzvZIn
	6jauZDmhYiv/bVejjdNKEzfjlTuRyjZYS1diB1FY6W5GHBJh7n3/6ZywGrARvRPiprbgIYRAQ7Q
	RP4ZU1faWsoU3I5z/4CrAbAlnWQika5dWO0oNHFeOj08iSayKNunIryHVHXshkpAGkNltfI4XUd
	GCPifgEtsV4j5BZnkmybEUApyOeka5a5Kvsq4ql+nq504BFw2jq4FJQZHq6pF2SPuWWB0DK0Mks
	JfkTw8AykqA2XoUErJsPwNDxVYDhu2Y6hGzFtH0iNuzzC6xTGxW7u3icUJcsb+lfNOt6IcvOQNA
	PEBiQUx477KlJ/Ua2QAezCJMDDh8fRWFDqypkANEIX3CY7m1gNK0/u7+cKX7tglhyheOsAT2eWk
	0oywaJF+g0/vKox3NLKXR5e21TxmMtvJpdenGmR7uE7Sd
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:ff04 with SMTP id 4fb4d7f45d1cf-6ba92c40932mr26037226a12.26.1796313450601;
        Thu, 03 Dec 2026 07:57:30 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm1896383a12.10.2026.12.03.07.57.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:57:29 -0800 (PST)
From: Jeroen Trappers <jeroen.trappers@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	sven@kernel.org,
	j@jannau.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	neal@gompa.dev,
	towinchenmi@gmail.com,
	konradybcio@kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] Apple T7000 (A8) die temperature sensors and thermal zones
Date: Thu,  3 Dec 2026 16:55:57 +0100
Message-ID: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_075733_268064_F1D9B498 
X-CRM114-Status: GOOD (  18.36  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Apple A8 has had no thermal zones in Linux: unlike Apple Silicon
Macs it has no SMC doing thermal management in firmware, and on iOS the
kernel reads the die sensors itself. With nothing reading them, the
only protection is the hardware failsafe (SoCHOT) at 120 C.

This adds a binding and a driver for the A8's five die temperature
sensors (two in the power manager, three in the CPU complex), and
thermal zones in t7000.dtsi on three of them that throttle the CPUs
from 70 C, with 90 C hot and 100 C critical.

The register interface is the one iOS drives (AppleT700XTempSensor):
only 32-bit accesses, a freeze / read / restart of each sensor's
accumulator, no writes to calibration, alarm or SoCHOT registers, and
the per-sensor offsets from the tempsensor0..4 nodes of the iPhone 6
device tree. The driver is adapted from Berkay Kösebay's out-of-tree
A9 (S8003) driver for the same block. The A8X (t7001) has the same
block; a compatible for it can follow once it is tested there.

Testing, on an iPhone 6 (N61), with this driver byte-identical on a
7.3-rc1 based kernel (the iPhone 6 port this work comes from), whose
t7000.dtsi has the same sensor node and whose n61 zones use the same
sensors and trips (plus a GPU cooling map for a GPU driver that is not
upstream); the v7.4-rc5 tree itself was not booted:
 - the used sensors (IDs 0, 1, 4) accumulate about 400 samples a
   second; the unused TCC0 / TCC1 are left untouched; unbinding the
   driver stops the used ones again;
 - 37 / 38 / 40 C (SOC0 / SOC1 / CPU complex) idle after boot;
 - two busy cores take the CPU complex sensor past 70 C within 10 s;
   the zone steps the CPUs to 1128 MHz and holds 67-74 C, while the
   power manager sensors stay at 55-61 C.
On v7.4-rc5: W=1 / W=12 builds (arm64, and x86_64 with COMPILE_TEST),
checkpatch --strict, dt_binding_check and CHECK_DTBS for every t7000
board are clean.

Tool use (Documentation/process/generated-content.rst): the series was
written with an LLM coding assistant over a longer working session. It
drafted the driver (adapting the A9 driver to the A8 offsets and the
iOS register sequence), the binding, the device tree nodes and the
changelogs, and ran the on-device register checks, thermal tests and
build and schema checks under my direction; a separate LLM review pass
found issues that were fixed before posting. I have reviewed the
series and can answer for it.

Jeroen Trappers (3):
  dt-bindings: thermal: Add Apple T7000 die temperature sensors
  thermal/drivers/apple: Add T7000 (A8) on-die temperature sensor driver
  arm64: dts: apple: t7000: Add die temperature sensors and thermal
    zones

 .../bindings/thermal/apple,t7000-thermal.yaml |  65 +++++
 MAINTAINERS                                   |   8 +
 arch/arm64/boot/dts/apple/t7000.dtsi          | 119 +++++++++
 drivers/thermal/Kconfig                       |  13 +
 drivers/thermal/Makefile                      |   1 +
 drivers/thermal/apple_t7000_thermal.c         | 239 ++++++++++++++++++
 6 files changed, 445 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
 create mode 100644 drivers/thermal/apple_t7000_thermal.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3


