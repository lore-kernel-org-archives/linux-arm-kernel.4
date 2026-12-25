Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE77606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 02:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cYfplni0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJNgjTZC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=; b=cYfplni09yKArsozwGqfBBbD1B
	bpeOjhQ7rGIiP8GKj4k3p1rMSK4hU8pH4Vw1lYE91CtoEeZ2AZ2RTOkCSTicslNbo+dyDI401bFrs
	1Lq314mm5Diu5gQ6o7QFr9lo3IAebZKw60CSBd9jh0jf9xDODGYxpRSJFx6aY21CGpBWBOUGtL9VU
	RR8t/SBGu9T73mRCXC82nRr85J6SUkODFwt6JH9R1Yy59gn8sWIuBFkEgY0bVaoQ7AdYpbHVw1jgt
	FL8uo2jL7zMQYGkyXBaAMJNPuLnA4HbS49ZBV37IG8HcDkJfxcB+t80hJpq52Ds8M61QZHHgdLHCR
	pkJtx0KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUn-0000000FvY6-0FeP;
	Fri, 25 Dec 2026 02:57:29 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUj-0000000FvX4-3dPh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 02:57:27 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38a3a7cb097so6415335eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 18:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167445; x=1798772245; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
        b=tJNgjTZCJK4IW7JMbTBMg7Y3nG3lieyuLe4JaFZxzFovMPa7T9oZbg8D2bk51B1fhg
         3B5qQHcLa1lK6LuhBDGpZtT8P1tmmMp7y9RFUDeJjehgMTT1NxAEu7EH3OasJdhJGdhJ
         HIkaVRWHAAEiX+9HMm3IWPX4JCISyjWkDFecXF5ih5tB4IKIpxnFDT2C9oNeLE92wuGY
         S2UvW6XJi/LlMkklVpOS25i9QuPV/F2+gddXWj2zTeOKdjKp/ssT3bAWOQynfPOPAME4
         KnWTbxq/u60FOrRt5tEKQOKuLJR5qJIxABTqWo3s3QrKENspN4nxtCrmKBjgrPzWqLhi
         zquw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167445; x=1798772245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
        b=qeu+y8X5HdlXcvcHOS431lxUm37oI7QWiE/7vl7c8S2j6I69I61ENl9nw8hhUTnJHK
         LgWMmAdA3H+4SNPZ0hLBxqcBa0wlqEuv4MAnlVIkJVMCnQhuPh11AxV4hfGUpsjnHkO8
         KwrvvCrh7kR2HwQyHQY5drWp+A1dxsCUS8JNCbEYDBKf0E8WSU35yavIgwOybXTKCCCM
         CiO+gTC9Vv7Q/uwuyj8al89B7tyV413364CGWuLXURnfqj3GAMqn7NqXFgkOFBRs2gfN
         W1k26sVmGUYmsMNm9Ynoe5Y+pOGOubXpct1ZNT0wVK3wS9S5LRwyDPjbyAQF9uK+4Ja6
         VzVA==
X-Forwarded-Encrypted: i=1; AL+hErFQsMl1vskQoDWAHZO56qNomYl9pVcQRYPDxcOE1QZkGWJIVzJA4NZn2UBr0jjPgt+NE+es1sh01Ztw9MZIdy3A@lists.infradead.org
X-Gm-Message-State: AB4q+uHlbsaGBfgb8YyJkvOEtI+M+kDJUab4gJmdldGWvDDsKPn9BBAt
	D6vnUv+Cl/wdlPPMqd+xlsfk0bl3mfWhV7cibMQDOjzYysK4pdb2pIyK
X-Gm-Gg: AZFdTZe/6J1OpMUhwanitPBnEQ9ypwRc3TPvbJdWPO6U7CL2iJm5eY9LEm8ACVHShZh
	8dSe/bo8sv95NyW6qTMbYIpHzDzx21ISVOy7taIa5dEpOpjHaiDl9rhxc3ix0zkCANk/BeaSGTS
	SgYaXpkN0Pd2jklABU+rMk3ksYPc7TxMpE1fhVQAlaNRJY4TGePjfgerk2DTCSTD2UCfTVoqQAO
	4rcAt9zRug3FnaKCxAaY6PuLl19A/YoOZbvdFSoQHfVTLpApRPQYVu0MMWpHwQ1BMO9kRP0vcER
	VDptkj+Cwof1WvGAWN89v0eF27N3df3Iq5/Q34DlSQd6nImwXcwgXdzWSrTrcEHV+f70iqrilr+
	aO4cKZ0+yunOZLvaO8ZNzwi1mui0jwTURpTUxkYuP1h3xbvIwvYMROGCgSd/jQqKsqIMOz2XxHP
	lE/1VZbW198uHzXVABSIpMO2lf3RkXvjeCROPtTMyFw27CwHG9MosWPHXL6YRBcKkZO8W/jR1NH
	o66l9akesRWQj6I8WjCdVYd0cuQ8COKc8QXYARL7FBARvHoaOLUqeKfto0jhCc1GxcIhTBGYFaI
	4nqStesEgTtndPbZmjtQtHEfqUy2z2wKXJi97mSGe+Ks/NAV0Yn/HL0=
X-Received: by 2002:a05:7300:8c2c:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38b278e3623mr13458752eec.19.1798167444798;
        Thu, 24 Dec 2026 18:57:24 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm11324537eec.20.2026.12.24.18.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:57:24 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
Date: Thu, 24 Dec 2026 18:57:17 -0800
Message-ID: <20261225025717.103336-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_185725_985770_B9D2FC2F 
X-CRM114-Status: GOOD (  12.17  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

airoha_ppe_set_xmit_frame_size() aggregates the maximum MTU across all
running net_devices attached to a GDM port and writes the result only
to the calling device's REG_PPE_MTU(ppe_id, index). When a single GDM
port hosts both LAN and WAN net_devices and PPE1 is enabled, LAN
devices use PPE0 while WAN devices use PPE1, so aggregating across all
port->devs[] leaks a WAN interface's MTU into PPE0 (or vice versa), and
a WAN/LAN role swap (via airoha_enable_qos_for_gdm34() /
airoha_disable_qos_for_gdm34()) leaves the vacated PPE instance stale.

Snapshot airoha_ppe_is_enabled(eth, 1) once, track the maximum running
MTU per mapped PPE instance across port->devs[], and update every
enabled PPE instance's MTU register for that port. When PPE1 is
disabled, all running devices still map to and update PPE0 together.

Spotted by code inspection while auditing Airoha AN7581 PPE offload;
compile-tested against net with aarch64 GCC 15.3.0 -Werror and
hardware-verified on an Airoha AN7581 board (Gemtek XR1710G, Linux
6.18.68) by reading REG_PPE_MTU(0/1, index) across GDM1/GDM2/GDM4 MTU
updates, confirming both PPE0 and PPE1 registers stay initialized and
isolated.

Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_ppe.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90..f055df7 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -104,8 +104,10 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port = dev->port;
 	struct airoha_eth *eth = dev->eth;
-	int i, ppe_id, index;
-	u32 len = 0;
+	bool ppe1_en = airoha_ppe_is_enabled(eth, 1);
+	int index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
+	u32 len[2] = {};
+	int i, ppe_id;
 
 	for (i = 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d = port->devs[i];
@@ -115,16 +117,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 			continue;
 
 		netdev = netdev_from_priv(d);
-		if (netif_running(netdev))
-			len = max_t(u32, len, netdev->mtu);
+		if (!netif_running(netdev))
+			continue;
+
+		ppe_id = !airoha_is_lan_gdm_dev(d) && ppe1_en;
+		len[ppe_id] = max_t(u32, len[ppe_id], netdev->mtu);
 	}
-	len += VLAN_ETH_HLEN;
 
-	ppe_id = !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
-	index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
-	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
-		      FP_EGRESS_MTU_MASK(index),
-		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+	for (ppe_id = 0; ppe_id <= ppe1_en; ppe_id++)
+		airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
+			      FP_EGRESS_MTU_MASK(index),
+			      __field_prep(FP_EGRESS_MTU_MASK(index),
+					   len[ppe_id] + VLAN_ETH_HLEN));
 }
 
 static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
-- 
2.43.0


