Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4630606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WX6jferF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPPVXBmY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AaG98LWp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=; b=WX6jferFpeagaS
	YkqRU9DHE0BU/r7Mj9CgtAP9E4Rhyl/gfeeCAHj0q023mF8mJ1eBncXvh8dXxcUptY4TWl/JjBczd
	rGCDthBVnuMsEq7AffYYWcQijQSsibacA/oVWT7MQZFsn5aO1KJqntryFN3soSUb+xGNauQDTrdw9
	A6XuW8N02VRAnE0C51EsG+astk9ByP0qc1Gx/QE1vrm+dfWM+CDP8VsZI8ddu6UsXthQYdYlaKHn1
	h/mLlSRDVyP4wsYkiWLgjDAhGFgOFRTaADo1Ibtx5A1YdQbwdQ+2XDk3IJYTDOuJbC3G9qHC7u6Y8
	JTb5goRQfdSYIVPO1J8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8LP-0000000GMPe-2u4Y;
	Thu, 17 Dec 2026 10:04:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8LJ-0000000GMN8-06Nw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:04:10 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bt874127793
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=; b=XPPVXBmYbwP18daI
	DYa0LeIL1XVVM+kNAii1oD93wgNjq8xiGBq7DJ/AJBueuSxN4QvbV4UEkgEkfPul
	ARjAemAP7EdOuyfWOE7OrhRJ6kYABmSAas9xXDo1qEMQxRbOFBdbe/yDx7MiYmoF
	M96qGv8UhVUpaLxTUOqRmo89N3mHd56qG2MUmIHoHxEu7AqKalmFt/Fm/u0siYZv
	zgI2YCDdlzVhnVIMML4sKtPFra2K17MbSTpRfpNfpxEzxeD/sslKQaExxTu1bKh1
	Z1284omiqSRiO55ZcZ10AqAdbDZTdGqAaw2Z0RganZ6f5+X+Ef1Y+vlFaoFsXIU7
	joDz5g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rkt0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:08 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f398eed127so9100485ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501847; x=1798106647; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=AaG98LWp0Lc5boflGsoUWYiz/33UnvjUB59/FYZBKL0GE7y2zhcas7UPCicaTwfaWj
         yAp0GodIUlWLF20kAckB08yRJR91ew+5kdxqtDVqQK/Zk2BxKTiHxVi81c/hRqKCofZB
         964NXX/nfsIZ+99D49mJFoRBMpPc5l+KbZOvfoxVPBLN686G7vvSu3FJ0o1I3OJo5pU1
         V8K2J8G+yWasq3spUV521s/45EgpEeVVwyMqJMK/8Z06ryflaDkdEyDNh99fT8K6UFqt
         Wk5eCkByDu+GNRs9n1pte7dg+0+4jK9+Q7AThuz7K1zausYRj2h+P5Hr+165rJBMgSnl
         f08Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501847; x=1798106647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=r+gWhcBxKamSGg4aVLFD5yDy9sryInkFGq/0wuhNz+qBiM0StoccjpUB/1rFQEkwqR
         aGST+qxLOyBiew4qGUGNM4wk0UgKI1r9IAtde7WRd3MZIF2/QB9MFk14XVE5qKIPsAaT
         7tWx1mf6LsUP8xy/cyAkmhsRlAbumUdDbmIKyKljOr1+4x6/VHw2snYsH8jS/9myLu/+
         suvqrCZD1OS7Hd9HMIcNRG1q/CRdy56OB3XsvvT4Pf/+1AA8Csd+Lp/RqZUQvs5km5vR
         c0XoE5vZBoK39Ji4b27mA67m/0A8g4CVW/jxekus0RT89/b/047bpbtD60a4jOHVGxY/
         8Fow==
X-Forwarded-Encrypted: i=1; AL+hErFvt2zsrE2kel/e33WL1bG0VHsVk2Z2BlrFf+UNIPpP/r4RQL1yeRO6qiAphxylI1C91thWA0lWrTXJEYztYZXS@lists.infradead.org
X-Gm-Message-State: AB4q+uGiudYsn/z5G9mRAqgftXUQUiD1t2GZtn0tpidZ/N3GemSO4joG
	KNPGTdmljyxHSUjXJw+j817tmFY96Z3MkKv2chMm3THoCddf7zyEqi3I1H1bDzznUMG1dBeiqV6
	vq9FG2l9SbrSK+ClhVidkHtrNxf3m0PvMCAzS5jRj05w7cox0kVxEvksiTvZU8+n6T51947U/ft
	1juA==
X-Gm-Gg: AZFdTZeI+QjuWUGAw0orpBFucBs8ClDjiI1EzrJpv13ukSB/fVCQw+sqLS3fb8ILAWW
	4zUY7oHWN8vWhu4M6mOtI7gMtbrUk2J89N50PoWQQ57nRzvyD1M8E/TRacrXk9LtEg5d3Egu1Dn
	rTjASSO5YTtFRFy/F62CrJ9XCIREujmQ5FxcwRqEuXafW4vrvaFaas4Hn/6lQtlL5BBOlJb1jRx
	PjlRE5qSmMG0KONOC/flr5Vx5vePDwfcqmmHzFgILdSUZHx76UKa03Sjv8OhdikXmEzgpzO/dgS
	3JNLzcc4g/bDyLglX6yQcNeQYNh095ggu9gxtIE+OCzlpFHABa43nDpcIsPpYQtD0EHFICxTQUU
	IVc3dGwgFZXC5wXeHTjjsMAfpIFqAUwX7DamSs2x7CpqNKCIxxQDSpdAs8acalo1MiU8FM44qbO
	Q+/J0EvCi9scTpxGz5PwM1PMReiVZNdqt5Afny2GbNOW85CFdq9g==
X-Received: by 2002:a17:902:c411:b0:2f4:9a7e:58f3 with SMTP id d9443c01a7336-2f54903c721mr13845315ad.58.1797501846962;
        Thu, 17 Dec 2026 02:04:06 -0800 (PST)
X-Received: by 2002:a17:902:c411:b0:2f4:9a7e:58f3 with SMTP id d9443c01a7336-2f54903c721mr13845085ad.58.1797501846455;
        Thu, 17 Dec 2026 02:04:06 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:05 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:24 +0800
Subject: [PATCH v27 1/8] coresight: core: refactor ctcu_get_active_port and
 make it generic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-1-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=4218;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=MLMwyFSNJ+pX2r3x0vrm2f0/gbZzEEvV6rm/bG2NPwk=;
 b=JjuortipcpGzdRwLKVJmWTCOzTtgErqOgke+iXPsvHrOgRR6ObfTZPJJ5vfIurbZ1uH6BHTzg
 9OHTrI9GjeYBTebfiAHXLqhbMmXZJIq919gG8/ydYBf9KGTqwTChneo
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: 99hWOzX6jXusB7_-LN0aOc0lFeXqIKd8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX1XxNAOkfv72M
 5MJITibqUzgzW74C0SudNo2dz6RQ15FEdXjXsInw26T1FuLQLN4+I23e3aI/7hb3NjiQ4dO/uwp
 k3WEVZyDLIaUEddt6q1u4K+Jmsf/DZ8=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23b398 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=X2OR_xvAb34U3jR-9o0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX+6T04Iq4mvjE
 pXxakrJiIXp9mhoCydqNvjpjTzQH5t8DRPxpZs06ScNWjRWO+izxMnf7zYR3uEek7mUFyjkvDvU
 U+Glf6HyGfaUadayC5NadUR/ZoajaH42GRzezWl8Oh+LcIGeASaBpiXOXi4/XgyHYoFL6C/fiOi
 AFd8R7dADPOqbxvm1BdCDjSv35iMytmq/DLQKLeZ8+lZvbpXEBBhMslVqbh6nJGjbl0/dNs88ob
 5cZu21YRsEgxSkJMPfRHuenGp7U2pE0zv7rFNbsJ9jdbVOAG1nkEckU8UNn2WT1BtZVhOcCgQoY
 HzaHBL04icN+F5IWzLo268u3l8fB6CAcs0TYdK/03lET4UGY+oWDJQIclI/B+RyY0fh3O9/R1Lf
 kY657uTahlkeCehEkBifS3PkJ3LfKP0xl238tMDDIkDL9GESGavkB5yI66J7OcagpfLslzSghXO
 l7xcwdcUe9ltmp54ykw==
X-Proofpoint-GUID: 99hWOzX6jXusB7_-LN0aOc0lFeXqIKd8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020409_184691_839CBABA 
X-CRM114-Status: GOOD (  22.91  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove ctcu_get_active_port from CTCU module and add it to the core
framework.

The port number is crucial for the CTCU device to identify which ETR
it serves. With the port number we can correctly get required parameters
of the CTCU device in TMC module.

While moving it, skip the NULL entries of the sparse in_conns array in
coresight_get_in_port(), which coresight_remove_conns() leaves when a
connected device is removed, and check the port number against
ETR_MAX_NUM in ctcu_set_etr_traceid() before it indexes atid_offset[]
and traceid_refcnt[].

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-core.c      | 27 +++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-ctcu-core.c | 21 ++----------------
 drivers/hwtracing/coresight/coresight-priv.h      |  2 ++
 3 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
index fc06756f2783..1bbc863cb4bd 100644
--- a/drivers/hwtracing/coresight/coresight-core.c
+++ b/drivers/hwtracing/coresight/coresight-core.c
@@ -773,6 +773,33 @@ struct coresight_device *coresight_get_sink(struct coresight_path *path)
 }
 EXPORT_SYMBOL_GPL(coresight_get_sink);
 
+/**
+ * coresight_get_in_port: Find the input port number at @remote where the @csdev
+ * device is connected to.
+ *
+ * @csdev: csdev of the device.
+ * @remote: csdev of the remote device which is connected to @csdev.
+ *
+ * Return: port number upon success or -EINVAL for fail.
+ */
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote)
+{
+	struct coresight_platform_data *pdata = remote->pdata;
+	int i;
+
+	for (i = 0; i < pdata->nr_inconns; ++i) {
+		if (!pdata->in_conns[i])
+			continue;
+
+		if (pdata->in_conns[i]->src_dev == csdev)
+			return pdata->in_conns[i]->dest_port;
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(coresight_get_in_port);
+
 u32 coresight_get_sink_id(struct coresight_device *csdev)
 {
 	if (!csdev->ea)
diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/hwtracing/coresight/coresight-ctcu-core.c
index 1f7c5eaf1f8d..d3aea32f822b 100644
--- a/drivers/hwtracing/coresight/coresight-ctcu-core.c
+++ b/drivers/hwtracing/coresight/coresight-ctcu-core.c
@@ -116,23 +116,6 @@ static int __ctcu_set_etr_traceid(struct coresight_device *csdev, u8 traceid, in
 	return 0;
 }
 
-/*
- * Searching the sink device from helper's view in case there are multiple helper devices
- * connected to the sink device.
- */
-static int ctcu_get_active_port(struct coresight_device *sink, struct coresight_device *helper)
-{
-	struct coresight_platform_data *pdata = helper->pdata;
-	int i;
-
-	for (i = 0; i < pdata->nr_inconns; ++i) {
-		if (pdata->in_conns[i]->src_dev == sink)
-			return pdata->in_conns[i]->dest_port;
-	}
-
-	return -EINVAL;
-}
-
 static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight_path *path,
 				bool enable)
 {
@@ -145,8 +128,8 @@ static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight
 		return -EINVAL;
 	}
 
-	port_num = ctcu_get_active_port(sink, csdev);
-	if (port_num < 0)
+	port_num = coresight_get_in_port(sink, csdev);
+	if (port_num < 0 || port_num >= ETR_MAX_NUM)
 		return -EINVAL;
 
 	dev_dbg(&csdev->dev, "traceid is %d\n", traceid);
diff --git a/drivers/hwtracing/coresight/coresight-priv.h b/drivers/hwtracing/coresight/coresight-priv.h
index edec5a7d2be3..fb0028b5517e 100644
--- a/drivers/hwtracing/coresight/coresight-priv.h
+++ b/drivers/hwtracing/coresight/coresight-priv.h
@@ -156,6 +156,8 @@ void coresight_remove_links(struct coresight_device *orig,
 u32 coresight_get_sink_id(struct coresight_device *csdev);
 int coresight_path_assign_trace_id(struct coresight_path *path,
 				   enum cs_mode mode);
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote);
 
 #if IS_ENABLED(CONFIG_CORESIGHT_SOURCE_ETM3X)
 int etm_readl_cp14(u32 off, unsigned int *val);

-- 
2.34.1


