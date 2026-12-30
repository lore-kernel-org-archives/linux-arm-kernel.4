Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FB6606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qqIriApB;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RcWYKFNy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=; b=qqIriApBmtGfeK
	AxGHEC+Go6l0kmUCvoNIfxhsc2Z5xSIBn+qNd5rjtYXdeGHX7QQrAWGtqhaFR9vCwpvF6oPvv6UHA
	qzLO7blxE6ByELQ2aQo+I8qxkoAfwgIpj5H2yXWq5/YmFrw+2Z5RI/0JOjoMGPa5+qziYiBvIrDJA
	p4r0MJxkxwZHJxlYune5AWMxniZ4vQWFXhD8NSeuyyMGPSCnNvIch4SIvYil9jwa7UsGEU2AKPJFV
	TX0T1ynPVA6GsjCqnhIsUsdjlzGzdQDDU2eR+slP6EDtkczTVTjZOdL5RrsuB+dx5yPGskYR+MdzN
	WD6ILZG7KKaxwXsugSbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9q-00000005R9V-0Zef;
	Wed, 30 Dec 2026 10:43:50 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9N-00000005QnH-3Z24
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:23 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c598e3634b5so1211112666b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627400; x=1799232200; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=RcWYKFNyvUH2Am8znfYwbu8qRVCSARJlTiQN48U5DSynJJahbYYxh8vrF2KYWXMoCx
         U+08PO4qt4qv20ZS12b4gbcO3zbHT6ClftFH9mFiERfoQBbiXdR2ljsiliV+2d0kjNww
         kpn6E3QYP23fovbpQSHfLnaBVGckV2BtXssMxLklatxl5C67D6jiGN/i/Nrh6AZr7/ex
         Wuf3Ua97KcDh4MELvirxa0PjQyTcSOaX/s5Pv8CPOFZ6bFZ9iVxhIN4ByDLQy05xknmG
         pG/ocFpVftL+6+Rnr0P321VnMPNDN6I8AvShknxS9wnnIrtqOtQxwJutEViS9pydHI1v
         JRbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627400; x=1799232200;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=ezqjTznk6yqc6OjI3DwV/wxtKML1vS2j5wkVUPilbZuJx2jDMbaSeeCvNXNYCH2wzx
         w23Te49YzhSwnnfJSZ+Gtzp/OVPuAn3BYNmaWqv4O9gZz6ZprusFsAdo9YOmeq+XvgPk
         Vb2lfpw0C+HFMWFv4MQQdGVOK1u0n8IuZqxplW+i5wYE0d1HFnhZeFGfzlkp6lLW41nf
         PkbsuiwFRMB/8IZt3UxGaj2TTpfFBL+PwFAPtSxig6koMeVlrhoAYO8nYNGK0/5Cr8yn
         0JKAS+oDaFvlIdMVe+M3D2bY6Nu9+uVQm4n4N2VfHq9L0r6++9KrQ25LySpsl85VblUb
         humQ==
X-Forwarded-Encrypted: i=1; AL+hErEllZRIcmJnxOzePwkSWgsXLudemzn2E7XTb6Ps5IyOOfJUa+SwfoepaiBVrIAxOwskFwPNZjT5Ov4/QFp2bCpf@lists.infradead.org
X-Gm-Message-State: AB4q+uGgSlbNkEdxDQS5jBsa1oWuo4HKPdNytVCuNXh2rkCk4e09myN3
	zvPjuQsEZInJ6CZcIPFbxvywCYLl0GYzqEnL4/xfFjfghuqyOqqN+2HEpAZq68yVRHM=
X-Gm-Gg: AZFdTZe9fd41UpEk3GvWAfP1y/onhg6mxOwJjDj4ck+pr6874SLdr4r9tsYXEsCxO+U
	igLa4l9HD6Q0B4cxNaaFeaCZugsnfnzEDAkPniFEaaPiNd6CG8ldryCkOQ17arg/TfC1nr2HYcz
	mHpcwOLH9LQ7fkJVyK4A8NMWWzZnWgVPIkUKvq0ZbbEFSKykRVxAsVFn30Ficr8V8i9iAutahRs
	B+ksAqM6mjKxB4ITQC1BhI9QHZtv7lfNuZ+EemI3Y3TlZdYn3esjBfXcrzV6cxaMxT4S2Igumaf
	niD1Phvud9N8++E/VX4QO9YJJRAob5eJQlQaOo1+nbczkI1+cfxImmLxButwwpL/bmaYNiusRWb
	itW219miD0zLIp9UimiydnqS81XM/+6uAKKf9sSazWBfFV/t/PJQmHZQizGJM2dHDitTti7o7dD
	xzjdXDXEEfIOntyhueCVzMcQIoMkSkHRJKoV/UvjJin3GYpkr9u4xL+KMQNvfVFOJOnAqo2ynPm
	CNOQCNikCHyvE44uKCiWI/4pnJTa8sdW9W2jzcv/Kl0eXyF6CFUIWCzaqWUNiJCvnLkKZ34xPAH
	JhaTkuN6YshP7UJNIn0yDu2wSaMD62A4ZAOJ3vipENgIY7D1jadO4kUcGmivS/EuPLo93QAdOjW
	NTC9Nh68RXVSpgl9jhSJMcGdHt27HIBvwm2oBnm0=
X-Received: by 2002:a17:907:3f28:b0:c59:6a25:f94 with SMTP id a640c23a62f3a-c59ea7f8814mr1590206566b.13.1798627399834;
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:15 +0000
Subject: [PATCH v2 10/15] scsi: ufs: dwc: export CPort connection setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-10-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024321_946823_6E8763E8 
X-CRM114-Status: GOOD (  16.42  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


