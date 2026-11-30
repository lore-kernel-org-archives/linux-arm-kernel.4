Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6D9606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w061Nfwr;
	dkim=temperror header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=MoEyIP header.b=Salohe9o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1tCmxR6i8kVZFerabzJwRq6AmrVvL7RD5SZ0I6pglEg=; b=w061NfwrCEMeJo
	ABdwNdrVy9YAY1lGnSKbaanTY8EkalyqRR/sczSDt7Q5tizz0Nk+2r3wYs6uHNjDynLkGDtCjIO2C
	YL5hXeYP0iLjsUn8hogd8WcxPcAp6+7A5GVKF3Y7acUpqxJqzlkiQj0ra7raN2EhdeSzJ8AFWtViJ
	Fc+IYKoBTQGKU9wDYgzt4MM/XfTJzGEBbt7XyM7n/keP0ql+dVGyKicn/N6DqlQnWl6Y8fAZrYFX7
	JCUrmYMjkAc/Cslf3vWg3wf9FxQkKrZlhVQzotO1kXPyhMWJbxFb/oFt6631x9R9667rJViAQ45zG
	nHhnaiSQc856qtYADFqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0rW-00000004XtN-1cUh;
	Mon, 30 Nov 2026 12:52:06 +0000
Received: from esa4.hc555-34.eu.iphmx.com ([207.54.77.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0r4-00000004XlY-23qg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:51:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043098; x=1827579098;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Fqo1S33ljk1YV9HS49dIbJklYWfyXzzqoGVizCTdu14=;
  b=Salohe9owvSHUNhGFsV0rp7ywSYt5AEZogHz5uDAZuo0td5whzD4c3wj
   3BgjB0OkRezMa4OodFQ0AKzL4+6mvf/LTlpPUjBOLSNqjTtYGsUxslnhb
   4yH8SDr8yvB7OtTWxkONEXnEt+aj5nPjoOhYT/n2k1NlcQMRJ8yr4LvjV
   jYwCQ782jqf7gWGBCWJAmQbY0S+8M56vAwEj+fYXTbkjGPma2afGpVMiA
   vjtwc0pSr8kyLSXEkiwIvMXWU9xGvFkQLms2ue/o654K8jTt9c/5AO6Ko
   TQB3LCeACiYOlQNMWWe4w7nsN8+efWlwLwKIsYNTeAr1TyaQtqMs2K6Sl
   g==;
X-CSE-ConnectionGUID: 0hfGQiUESvCYtt4JIO+CjQ==
X-CSE-MsgGUID: 8/o9x4dlTsqTFMcwW6NrGA==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces01_data.me-corp.lan) ([146.255.191.134])
  by esa4.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:36 +0200
X-CSE-ConnectionGUID: QxdIuEZkTg+NtT0jn/QvQg==
X-CSE-MsgGUID: tK+mnX8aQiOPj6n0xJUOgA==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.3])
  by ces01_data.me-corp.lan with SMTP; 30 Nov 2026 15:00:10 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:35 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Mon, 30 Nov 2026 14:51:12 +0200
Subject: [PATCH 4/6] MAINTAINERS: Add entry for Arteris FlexNoC PMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-flexnoc-pmu-v1-4-76c1ecf6f188@mobileye.com>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
In-Reply-To: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_045139_020431_EE7C0172 
X-CRM114-Status: GOOD (  12.58  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a MAINTAINERS entry covering the Device Tree binding, admin-guide
documentation, and driver for the Arteris FlexNoC packet probe PMU.

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 782389bd5cd3..78802945f19f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3965,6 +3965,13 @@ F:	Documentation/devicetree/bindings/net/dsa/arrow,xrs700x.yaml
 F:	drivers/net/dsa/xrs700x/*
 F:	net/dsa/tag_xrs700x.c
 
+ARTERIS FLEXNOC PMU
+M:	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
+S:	Maintained
+F:	Documentation/admin-guide/perf/arteris_flexnoc_pmu.rst
+F:	Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml
+F:	drivers/perf/arteris_flexnoc_pmu.c
+
 AS3645A LED FLASH CONTROLLER DRIVER
 M:	Sakari Ailus <sakari.ailus@iki.fi>
 L:	linux-leds@vger.kernel.org

-- 
2.43.0


