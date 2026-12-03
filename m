Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1466D606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SSHjAstU;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=bJHy6iDb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=g/Uusc5w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9yzbdEzQSWCKr2pOqGD3x9Zq9e93j5By5NX5OCwWN+Y=; b=SSHjAstU7bS1gh
	fwbtl768u+eCwX7tEpS5wMIql18GYQ+R1rjCYhgnIhBJ1YOKMKKGrreNLnwgh6QXEqiY7NwRE6P1W
	Obyc+Gl7b6s67hwcyIq1Exb7SwcxInMWCtlJ/HJWMBLrZpLoBhoN1jjNpQWWtEq3JvytlP7dhutGY
	QMIJjuuMbE68Lr86JcmDNHhUK/lMfd7MWVy4nIuQwEYJCtCFWLaktvqoOcOeZpsyMUDcPy4ivXnSe
	Fsmh5r7Ri2zUroGfsHk2TEkaRNWfxEvBNhvVhbbXQFOCyOlPBdSITBJ9xTzsgivSM24yySnDZDNec
	CS0+kS3JdxjUIMD1P7jA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8rS-0000000FA9m-4AMd;
	Thu, 03 Dec 2026 15:36:42 +0000
Received: from flow-a1-smtp.messagingengine.com ([103.168.172.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8rP-0000000FA7m-2HXN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:36:41 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id BF42513802D1
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 10:36:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 03 Dec 2026 10:36:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796312198; x=
	1796315798; bh=9yzbdEzQSWCKr2pOqGD3x9Zq9e93j5By5NX5OCwWN+Y=; b=b
	JHy6iDb2hFDJs0dpnvFwCLd3zopRY7PFI+5OFjveE/AkUrNPbWzVRd1lti2SPtKG
	kXgQFVQm2CHiK2bQ7MZjqwWZZJvhUIDSkL8Sactp9IHMSbNm78AgbmFWhr5knI6A
	u3xx7t7uKk4nBxp5dskApDoHxREnO2/atKXgfyPi5jXWgF9H95LGRxEFLWWkC/Wl
	G5mBu8oQuGNPN0AagOv+kSLzmYrOU3m0CVdK9HYc28PVTLVfPH16u1mKzz/P+kD7
	0DDfBpKBVlbyeki8OKAV8c6fTr9GiE+98MoEz/pRwSxPTvvxs6yhpgR6Fbn+7I09
	dOppTXJ0Kxhj0FYGxElvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796312198; x=1796315798; bh=9
	yzbdEzQSWCKr2pOqGD3x9Zq9e93j5By5NX5OCwWN+Y=; b=g/Uusc5wN4N59ADYM
	3QLKHaYYOqR94puKUj6zivYROl8tl5bJzkPRXcYPeB3kMFzZUpB1UceIfyC1Zu2u
	V8ZRjB0DfvsjY48gTC1YzWN8naFIrkzKK2ITXkCB6IMNmnRZ3VfkTkQSqikk7kEZ
	jatBfq2p2coqatsNInx9DkXEg/3+TdU8FaOsMfauxQ7p4O+gjyiwvu87asb2pAaE
	qdQiM/agpcGxcxkiKTpuCRIVsg3M8y1w63DywJ6kzL8lLuu6tXfX0LWT2QpvD9as
	ecRRfwAaRL8f0+A65d5JxmW6ihIKq3XSLDKjwCSq6gjmwxPeLr3UQ7i4W/uvhGYG
	6t2NQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796312198; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:arqA8JavO5KDIpzo7MjXEoCVeVYtTWbeHrCSB4xQYCzlsuU
	Zvqipm357S24vhP5+A7G4BMZXnXaL3MlbR8BfkOv3wKWmPK0eunoRXQo3OOPu1j1
	yug9ubJOmkh0ANA+8Cc7RX0MYlqFaUGd2ySRp8Ve1ON4BFku4eEqEr8WPSqo8wWd
	GuuQtf2TiOflqpnKDvW+EB1+B4fRjSwjl4BtKEs45FYy5ChtZ5AuFFsEeeHj187E
	QqUvWGWsH6aIVPfEy1zNzGrdq1eYqlkkr/24+Wl7nC9DkpjdzyEsl+uDVicbGog+
	Ef/RZajmmO/DlcySoNBLeen/c7nAeoq1/+DNvsA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:a37hPgiGwDBuxzIj9cX0VLdJcgrq7Jj/86tAQkdiGr8=:0PcTM8j0PDwRvBvKdG4GZ4vLVPkoJ1lRIdqrzibjs3Q=;
X-ME-Sender: <xms:howRa2PhJ-bRD8REeavMPOAzzHgx7IxGjIiPMx18A81i97lN3yXBKw>
    <xme:howRa6IwPqV8CU79m3jeFjsCiBdhMI9Er5euLmCyzOhNN9oMZNHrzWbZyuPV-QOU_
    qZh_x2LQDzXwkqz0g_oOja2yIr06WsM46GmpDnNJYgx8IwdbWq_hpF0>
X-ME-Received: <xmr:howRawrJ7quCmzhhfuKBxXAgFrg-COe5lBQZ758_uO9faJakA3Csp3RW7to>
X-ME-Proxy-Cause: dmFkZTFjpt4SxzZwNhSNxN21u/m3TgHvIm1pi4ifyXVxq5zgGW5PYhpUaV7Zh+TA4jfyZY
    U0ReAyMbAHg5+4vVTWkTyR+LCfzDoeJ3QkhVoU0z+2JVXkrDXtIJdz+FTwXhV2v+lK0Feh
    V36gcD7GN9N4QGCdZvYk9fcryRur5IOKVro7EO3/J8/PuwH2pPUef/Cbkt5LotdBW0jt6S
    sJFH4V+lEzrKbBqCCUzADBxZYlV2M5ZHdiFjYkEzPIa5Q21hk76/3LTZptz46OAwXZ2LJn
    YntmSMzEfucj5JQPkRQYSa2P/N3nGbf2ZBlVPaw1LWo6PmpMaSllna45MYdFt1D73IGWbE
    0v0PV8Nc2EA1ZV6ElZpeQbXnZno74f+4htQaaSNkQ9E0X0l48288dXlHlJMBtUbh0uu/yy
    XEv77UeHE3GECjd6q8oqOft+5esiw6uRszEOO1fFwCBfowch3peIfYNyE5HtFlHDf7wCz8
    wD27s/2DC+66K92vvh/IsMBQW2rrncW6HkxBndY5UzZP6lsYYosXNFUgQc7AmcIOOmTIeG
    +ux1Xp+qOU5jdIYDF7LDjcnld0plFAhwaO5NSzxpTm/abQquBf2SqyuADTXdPyT9+c/3Zg
    EFHSX/5uiHxfrLuH7Reg+0WETtDXLVbPFAGpr3ijbfF4/m+Fa+5TlZlvYrYQ
X-ME-Proxy: <xmx:howRa2PUoFyXFBQnRyA0FWBY0rvefDg4mz71iGRRVcanSDR07dnNhw>
    <xmx:howRa5jzCndv5ZAcOx_XuHCx1Ve7VfWSGFM6qQ4gvNLnaL7agirBxw>
    <xmx:howRa6bHhCepwTGjL8nTNDmExsn22Pl3Zfw_iV0jsJif0nrTqpHoRw>
    <xmx:howRa9i2q2Ksve2ru1K3YrkjOe3ORiqX48hpLUIiyueADLpWefDFcw>
    <xmx:howRa3tTvNehp_kE-K1zEA_xzyviGkMRJlz9W8nxFoiE1-GO8vi1x3hv>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 10:36:33 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: [RFC PATCH v3 1/4] dt-bindings: arm: novatek: Document NT98566 EVB 2V3
Date: Thu,  3 Dec 2026 23:34:37 +0800
Message-ID: <1bddaa2068c2007c09709ad3cdfa73344da52e9e.1796311961.git.evan.zean@fastmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796311961.git.evan.zean@fastmail.com>
References: <cover.1796311961.git.evan.zean@fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073639_918935_795D6962 
X-CRM114-Status: GOOD (  12.90  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The EVB root node lists "novatek,nt98566-evb-2v3" followed by the SoC
compatible "novatek,nt98566".

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 .../devicetree/bindings/arm/novatek.yaml      | 28 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++++
 2 files changed, 34 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/novatek.yaml

diff --git a/Documentation/devicetree/bindings/arm/novatek.yaml b/Documentation/devicetree/bindings/arm/novatek.yaml
new file mode 100644
index 000000000000..c9928f051c06
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/novatek.yaml
@@ -0,0 +1,28 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/novatek.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Novatek ARM platforms
+
+maintainers:
+  - Evan Zane <evan.zean@fastmail.com>
+
+description:
+  The Novatek NT98560, NT98562 and NT98566 SoCs combine an ARM Cortex-A9
+  processor with integrated peripheral controllers.
+
+properties:
+  $nodename:
+    const: '/'
+
+  compatible:
+    items:
+      - const: novatek,nt98566-evb-2v3
+      - const: novatek,nt98566
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..ab5350eaacc5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3369,6 +3369,12 @@ F:	drivers/rtc/rtc-ab8500.c
 F:	drivers/rtc/rtc-pl031.c
 F:	drivers/soc/ux500/
 
+ARM/NOVATEK SOC SUPPORT
+M:	Evan Zane <evan.zean@fastmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/novatek.yaml
+
 ARM/NUVOTON MA35 ARCHITECTURE
 M:	Jacky Huang <ychuang3@nuvoton.com>
 M:	Shan-Chun Hung <schung@nuvoton.com>

