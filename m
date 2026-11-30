Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6663E606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F7NUUR1l;
	dkim=temperror header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=MoEyIP header.b=qDIUP2An
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lz76Omp9GU5Tj7KjvnysHnZJJEq8eBMyRc33u3DOIZY=; b=F7NUUR1lc7OeyF
	CeBtpjcX3QjBRra1BYhBDBYFmMgi/LUiZMbyvnJjqMxHTASVJm8b5PPsB8jnyTJwG8NOGzdcl1MSp
	llY8NnGmN/wu8hnGgTVyquSuTQe8TSSFrIUusQeLse1uJLbNGhxlEHOxLyDTObH1ptqRnWEfZ69i8
	TmYV+ReuT4tfE9Sh0HTXcS2fh7lgbsMRE9/i/gSu1meRwH1HvyXHGgurDNX9iX0O7e5z6x1gfqRIj
	HrfnV97vd/7MyS+71STnZh4T/89pxbMJ/+EJ5D6tQUkRn0v0JfcENEHLw58uKnfnrkXADaOH4KuNh
	u3NYrvOATFc69ikQzwuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0r6-00000004Xn5-0cLB;
	Mon, 30 Nov 2026 12:51:40 +0000
Received: from esa4.hc555-34.eu.iphmx.com ([207.54.77.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0r3-00000004Xl9-2XoQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:51:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043097; x=1827579097;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=/zcdcyXGEZ4UTJ77qZO6FchplSdWNDymLmZvjvd2RZI=;
  b=qDIUP2AnYW82kpGkcXmKbk2EC0Jv83WspwdCKY8Ww1ZHvRcCJqjqTw9T
   DjR4/e1Z4e2LuE7XHIgOy//29X06EVAeKCNTA0LUs2mBQf31rUaBQZmKw
   dhJ1uJFOMwpKR7JS9h+RFPNZjsiyUpua7+5tbWgESoZ0I5cPWHD4llqYE
   C/1aQK9AmISfZH5uDLRo9H3+5qKCkxYuwAmXIUrF2OCfQ7ibm37CKuEy0
   HfaseT9M8fklyNjkyXiJR18P7aGQ/zsUmHuaJ3h/NeKiBwnac+voLYqWO
   XAitxM+wvScLtrUjVPBoI6wS7zk1teHvja/nOnFzVdy7t2uIpgTtRzSY/
   w==;
X-CSE-ConnectionGUID: 0hfGQiUESvCYtt4JIO+CjQ==
X-CSE-MsgGUID: sSSBdzWYRAmUmZYB8VfzVg==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces01_data.me-corp.lan) ([146.255.191.134])
  by esa4.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:34 +0200
X-CSE-ConnectionGUID: ExDpAV+9TYO4USJprKaXXQ==
X-CSE-MsgGUID: HM0tQ8LyQouB9Ff52Zf8BQ==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.2])
  by ces01_data.me-corp.lan with SMTP; 30 Nov 2026 15:00:07 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:32 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Mon, 30 Nov 2026 14:51:09 +0200
Subject: [PATCH 1/6] dt-bindings: vendor-prefixes: Add arteris
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-flexnoc-pmu-v1-1-76c1ecf6f188@mobileye.com>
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
X-CRM114-CacheID: sfid-20261130_045137_959283_FE837514 
X-CRM114-Status: GOOD (  12.07  )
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

Add a vendor prefix entry for Arteris, Inc. (https://www.arteris.com/).

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index ba2002969373..70ec986b1aee 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -180,6 +180,8 @@ patternProperties:
     description: ArmSoM Technology Co., Ltd.
   "^arrow,.*":
     description: Arrow Electronics
+  "^arteris,.*":
+    description: Arteris, Inc.
   "^artesyn,.*":
     description: Artesyn Embedded Technologies Inc.
   "^asahi-kasei,.*":

-- 
2.43.0


