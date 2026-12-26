Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39C6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a3heab51;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EKcgNBGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=; b=a3heab51Wz2zA5
	bCXDM2Piypza3y1vv0jqPHexXtxJErkVkNg1sp383mbEKuRIKXumjGvWNJXNcr9qwuGS23fbF7bC/
	2P6mR9BX0VFqvzOyKxvxQrrorizQJWCGsUkhJZJqd+1jJfWiSqYyM9AbMLiVavTjpmRtwwCoyTRpo
	Sk3ANQeGy1+LMiSb9f4bNz5rRbGU2C6waVfvQzB43b1naTUmMexiHuM+Imcvv71BnG3bs10PV8lbH
	oRa5OCz7iKO4IPDZITVd+ojUNyoPoFFsoeJrseupFsHTl1UzKJhBDPZFFE2eC+zBljcekDH/dh2Ss
	qOPKQVKfzYC+bWzn4+tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0L-0000000H9gN-223g;
	Sat, 26 Dec 2026 08:19:53 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzw-0000000H9MW-3vg7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:31 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so5510777a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273167; x=1798877967; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=EKcgNBGNgxtdUNnK7kOHnrkVPvKAY/6e34Bu42rLoN9sZC9HUD7Lb8UzWU9O4MNtgo
         7d8aaA6PN5ZtKw4XGeOlfOOI6xwM6bzvYrbBc2t0XJDQHpW5c0votFvyP/FS4IdGgbgk
         SJ3RW+EQ9G+DJnLeZRL4OvUNP6xDhnv4X6DAc9XeoPy5+Z7o6SKuQwmNmzOJJOThihrS
         t1op2PH5H2uXnWG8PDM8UZ/ks+HK2Ts/8gX0OihbJQ4d7+LBTGHfS/r2aeH3YlF48iUp
         egHScDBx6wN2TznprjosKAU89RW2ZkX35NlZ74vTdQnfl9Pbkrs6/r+ZXb84g83hUiZx
         eUlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273167; x=1798877967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=EfAo6id7mHTdEAzz7c4YhAH+4Kg6n3p4UJU2R3yBYBn4E44MTp2MoG3dibMeDiDWVR
         stkNK9jumZD8F3fSLgm7hF69hVtoCIOUcAWGR+SmsHD9ToEpr/yvTgkpIlpM3KqQGgqt
         hch316CkkCPaX3Z6D+oraVIQ8wK+HSKQDvLReiBMefvWPTT/L6fko6O1KiI+T1HYQD3F
         GfsQZ7PWZDQlaM9TTwNcqAZkE8ZfvMFhbdpOGDQ4zbqTwbzzshmYOF0Dk9dhEBMfXGri
         UF4kOZ97E01XGelDtW9nY4GR/TtwEUFLRMnKyzRRHgPWDu4j51cR68qrTLuIuBckpDqw
         pQuw==
X-Forwarded-Encrypted: i=1; AL+hErEA7Co+SPhKx3tNz5CwuNT5TYU3CrimAQXwBhRzz5jB70spiLyS3HA7V9CHN/86zB+Xln5ROL8rpNfDPuCFdOJE@lists.infradead.org
X-Gm-Message-State: AB4q+uGcEvGCJfwbNUj0OKjClcTcr+mRucVOscA4je6JPD6sk+HLzmzl
	Hg0rapTaQNqrpykNVexM5GAoRF1IVkD4YhVFCMinjdcHpEEaSe53aEcbDNRCXYhHBLQ=
X-Gm-Gg: AZFdTZdKDvQpSvhF7Ys/m6My/cUFp/smV6R9ZKlIeP9tR1Lit3HZKOhjfWxbyPCmW8i
	x1aqg+yFUUqtZdvIGxSIijbPWC6h1dEW7kbr5kiRcaTFhN/KtehHxjfxlsfUUQaZd5BqMrfd5S6
	BqqcqUr7MLZktzXRtioLMTq0d0/lztxzn6RAT2lrayaCiPmDF5Jad0BXhB8w30sz7Se0PD4J9K1
	rTkykFd1irdjeVLeWDvoGJnGljsvqEVrvnaL1vemMM6FV5vQ69sSKfXZ4s/PBXsecp3mZ4GFB00
	egkdBnMXBOv+/cTh9SE4Hh+/H3iQZR1UxZRM51t9YHClQanIw8/LrbqRwyyO/l8eBDgqaDZKFif
	t18ygxvPsRDgHB+cQbztxg9bwQOMBAG5ckPLcOABv4ADDNJ0HHYQujrvTKbWOj1Yp4YqI6A2Ixj
	kgrNrOpaf9Vml3elyEpjcXPeRRomkhkb+QHTn+3PJzOhat07mZ5DeTTEYbucyl1XPwq6G6mzdim
	Z+Cjjl+DyAwbfTIRjOI2u8aSRq7q5E+vxujjq7ScWpL4Gg6AIOEitw9IK1p30CraRDRVcmSUDof
	voEazq+XyWmkcGUO2glcxFkREvU2thQOqtVcceXTiCjECikEXmBQsxHzKJVgchKP8LR8J9mePY9
	KTinGJ9ZGVnyUWIQdlsTKV+8wZHn0CcCt8WPP38TaXu0ST6m20w0t+KO0toAp
X-Received: by 2002:a05:6402:280d:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6d2fcc61975mr7333518a12.5.1798273167413;
        Sat, 26 Dec 2026 00:19:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:08 +0000
Subject: [PATCH 10/15] scsi: ufs: dwc: export CPort connection setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-10-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001930_152172_3A613278 
X-CRM114-Status: GOOD (  15.73  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ufshcd_dwc_connection_setup() is currently static, so external glue
drivers can only reach it through ufshcd_dwc_link_startup_notify().
ufshcd_dwc_connection_setup() also hardcodes an invalid host N_DeviceID
(0) while setting the device's T_PeerDeviceID to 1, the device's own
N_DeviceID.

The upcoming Google Tensor G5 UFS glue driver runs the DesignWare UFS
4.0 host controller with a valid host N_DeviceID (0) and the device's
T_PeerDeviceID set to the host's ID (0). Without direct access to
ufshcd_dwc_connection_setup(), that driver would have to duplicate the
CPort attribute setup.

Export ufshcd_dwc_connection_setup() and parameterize local
N_DEVICEID_VALID and peer T_PEERDEVICEID. Update the existing caller to
keep programming the same attributes as before.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufshcd-dwc.c | 54 +++++++++++++++++++++++++------------------
 drivers/ufs/host/ufshcd-dwc.h |  1 +
 2 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index fa6ef641e4c1..26c66da3a076 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -125,9 +125,29 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 	return 1;
 }
 
+static int ufshcd_dwc_setup_cport(struct ufs_hba *hba, u8 peer,
+				  u32 dev_id, u32 dev_id_valid, u32 peer_dev_id)
+{
+	const struct ufshcd_dme_attr_val attrs[] = {
+		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, peer },
+		{ UIC_ARG_MIB(N_DEVICEID), dev_id, peer },
+		{ UIC_ARG_MIB(N_DEVICEID_VALID), dev_id_valid, peer },
+		{ UIC_ARG_MIB(T_PEERDEVICEID), peer_dev_id, peer },
+		{ UIC_ARG_MIB(T_PEERCPORTID), 0, peer },
+		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, peer },
+		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, peer },
+		{ UIC_ARG_MIB(T_CPORTMODE), 1, peer },
+		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, peer },
+	};
+
+	return ufshcd_dwc_dme_set_attrs(hba, attrs, ARRAY_SIZE(attrs));
+}
+
 /**
  * ufshcd_dwc_connection_setup() - configure unipro attributes.
  * @hba: pointer to drivers private data
+ * @host_id_valid: mark local N_DeviceID valid and set peer T_PeerDeviceID to
+ *                 the host's N_DeviceID (0) instead of the device's (1)
  *
  * This function configures both the local side (host) and the peer side
  * (device) unipro attributes to establish the connection to application/
@@ -138,31 +158,19 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
  *
  * Return: 0 on success non-zero value on failure.
  */
-static int ufshcd_dwc_connection_setup(struct ufs_hba *hba)
+int ufshcd_dwc_connection_setup(struct ufs_hba *hba, bool host_id_valid)
 {
-	static const struct ufshcd_dme_attr_val setup_attrs[] = {
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(N_DEVICEID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(N_DEVICEID_VALID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_PEERDEVICEID), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_PEERCPORTID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CPORTMODE), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, DME_PEER },
-		{ UIC_ARG_MIB(N_DEVICEID), 1, DME_PEER },
-		{ UIC_ARG_MIB(N_DEVICEID_VALID), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_PEERDEVICEID), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_PEERCPORTID), 0, DME_PEER },
-		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, DME_PEER },
-		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, DME_PEER },
-		{ UIC_ARG_MIB(T_CPORTMODE), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, DME_PEER }
-	};
+	int ret;
+
+	ret = ufshcd_dwc_setup_cport(hba, DME_LOCAL,
+				     0, host_id_valid ? 1 : 0, 1);
+	if (ret)
+		return ret;
 
-	return ufshcd_dwc_dme_set_attrs(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
+	return ufshcd_dwc_setup_cport(hba, DME_PEER,
+				      1, 1, host_id_valid ? 0 : 1);
 }
+EXPORT_SYMBOL_GPL(ufshcd_dwc_connection_setup);
 
 /**
  * ufshcd_dwc_link_startup_notify() - program clock divider.
@@ -191,7 +199,7 @@ int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 			goto out;
 		}
 
-		err = ufshcd_dwc_connection_setup(hba);
+		err = ufshcd_dwc_connection_setup(hba, false);
 		if (err)
 			dev_err(hba->dev, "Connection setup failed (%d)\n",
 									err);
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 708206814900..7d45660d051c 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -82,6 +82,7 @@ struct ufs_dwc_phy_pair_data {
 	u32 value;
 };
 
+int ufshcd_dwc_connection_setup(struct ufs_hba *hba, bool host_id_valid);
 int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 					enum ufs_notify_change_status status);
 int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog


