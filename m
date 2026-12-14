Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0885D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q/uBl0uI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QnrkJaxv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=; b=Q/uBl0uIpxwLkFyQpcD3tizTFG
	wr01hK5BlRhiw86DNTpdCVpIW2c4x0LQYKJZQoIqHFNiIXlKsiEdz5SUIdlqDWF5BJMR6TZ5kaeFj
	Q1Sxj6rPHd9csDX64aNfTGmwE4E5oPjVHaWgVDfuD/hkABj2gYc/iwvLqwtPhn+nrfaBLUC7CwEdB
	J8NPcSZ2o2BJuu0y/nAhQ+nleOLehgFBskQQ+uQvC18HWBgzzwZQVDDVk59PUiTWmcA4Qy6kUBeyq
	jdtqgI3A4+X3Vc2MlFba2l4Hxd9A8K6f4WjchDBcTldSnPg/15uu4J1zxhmRaewXBNDFRP5dl97Uc
	W2CIhpnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBId-00000008gFM-4ARk;
	Mon, 14 Dec 2026 19:01:27 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBIX-00000008gBD-0TF2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:01:22 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-57eec0f63e8so4112059b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274878; x=1797879678; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
        b=QnrkJaxvFs3M3DTy0ZZK+ehNFg1Ov6m90PKLbRe0JFcC56xET0kDunXzYZPJ2QG08q
         VeTvVjbso3qIuaxiD3bFUukHFFmHjRmB/zfCXyQrawBrsw+dvJhpG13dn2XRpmAm71uV
         cxFMnimKA9Ko0GuuQbH3Lcv7Cfxx8w+prhOWuhlnChq5Mj/gVnhxjohVgtCO02Qw5+gh
         GjlfRNQN6kJpkjfIFLbSnWeeQqOiN5QKbvytcxv2cwnPKfFSxFpO3ueknFwDxfGYaK7y
         sWYeymLMiK2IR03u/GDUfv3Mp9pheJNSirfO9mU5NM//qA5OvBYNRtCKrTJv+e6pyTcr
         SF0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274878; x=1797879678;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
        b=vJd615tPB0rJubkIoyDepy3jVFelDgZCXNyh0FMuX4FOqyIFibEZpTFsrigUmF5IDc
         +Gkg+0CnD0oY+XOv0W8dpIJ9E6NqUMGyzGCsROrzy5VzTVBSTXTgkhhOaGoCGBMoy2dp
         oAlOFGtKqLLno8FQjQG4LvQ537bxXOSho+T6tvDylxozW4DZx0bHk84+rDuouV4zAALg
         5BDTBVoDq7aTZXnIjBqJR4Pmc9Hir+WuITm8oy+oQN1Wujug5UceJMXLse0AFc7DTrGa
         YLUPnEKjR+5uWDvK7DKQlL5dZXIJ9BwVQE0zW6g3j0emNRebGp8T+h6JyyJBsSzr3t3F
         dTtw==
X-Forwarded-Encrypted: i=1; AL+hErEhalzbt+2sTVKznR9kEIohU7UV+ez3+lC+74zWJVD7egVziEd/tb9WGrlcFJqEzH8spBttRTqHL0ku/HEji1gs@lists.infradead.org
X-Gm-Message-State: APuU4Z9jJwUYbjfX7XtPIDhDeSDTmyXV/B/Qr7txqFbL9kebqR6p4y+y
	uBgYXH0AcQlzxc6uMYH8jUtEnzMRDYAj1iOfqjZ+iQ+hUvvJkRXhs55WcVPS4teoxlLuJBQaqCy
	kOUunBNxZ1w==
X-Received: from oank18-n1.prod.google.com ([2002:a05:6871:ebd2:10b0:4a6:d38f:a0b2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1301:b0:57e:b7c8:aef
 with SMTP id 5614622812f47-57fe9b79acfmr8276620b6e.44.1797274878096; Mon, 14
 Dec 2026 11:01:18 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:10 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-1-irogers@google.com>
Subject: [PATCH 0/3] ARM/arm64: dts: broadcom: Add Raspberry Pi AXI PMU nodes
From: Ian Rogers <irogers@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stefan Wahren <wahrenst@gmx.net>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_110121_146903_004BEC68 
X-CRM114-Status: UNSURE (   8.93  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Broadcom AXI bus performance monitor (`pmu`) nodes to the
BCM2835/2836/2837, BCM2711, and BCM2712 SoC device trees to accompany
the Raspberry Pi AXI PMU binding and perf driver series:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@google.com/

Patch 1 of that series (`Documentation/devicetree/bindings/perf/brcm,bcm2835-axiperf.yaml`)
has Rob Herring's Reviewed-by.

Each node describes the two hardware monitor register blocks: the System
AXI monitor (direct MMIO) and the VideoCore VPU AXI monitor (accessed via
the Raspberry Pi firmware mailbox when supported by the running firmware).
Nodes are enabled by default because the perf PMU driver performs no
background polling until perf events are opened.

Tooling & AI Assistance:
Prepared with AI assistance (Jetski) and verified by compiling the
affected ARM and ARM64 Broadcom DTBs with W=1, validating them against
brcm,bcm2835-axiperf.yaml with dt-doc-validate and dt-validate, and
checking patches with scripts/checkpatch.pl.

Ian Rogers (3):
  ARM: dts: broadcom: bcm2835: Add AXI PMU node
  ARM: dts: broadcom: bcm2711: Add AXI PMU node
  arm64: dts: broadcom: bcm2712: Add AXI PMU node

 arch/arm/boot/dts/broadcom/bcm2711.dtsi        | 6 ++++++
 arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 6 ++++++
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi      | 6 ++++++
 3 files changed, 18 insertions(+)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1.987.g2ec0ab4260-goog

