Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0030F60A2623
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J+yAVUtq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e0g7uozt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZK3iT+04
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=; b=J+yAVUtqkM1R/O
	Bp47JNYAqTbFXdUWFx3ZCyjBOneFNwO+5tJBntMs60nCudd2adO6onOc57gPD5TJN5P2nDMaAvZVD
	1aznycRgtWEWW4FTkNHb7DfY5WG/OMeUXTsUJxpDYnPtymhDpn7G+SDRHmUGEfy9JIgvrLFMsPtVS
	3GbVh/2V43JGu09ayuT+YsfrTNfMcTVCOCOMfY05jnZiu08WoJcChs0PJXnnx2WEkrM+aRTlK2bQa
	otxGe721ZLFjULoeSRwlxj+iNZqPE1xN6bv79CVOJEycf9RBPZn7dvdXvCNpXUAi6f+XzMm8T5Q2b
	+3ejSYsT18t77rWCXgug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ZJ-000000079mW-3Ejo;
	Mon, 14 Dec 2026 10:46:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ZG-000000079kE-3i6H
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:46:08 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhEKv1001240
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=; b=e0g7uoztLRL3N+zU
	i5ZJPWgmlQENdcwRsRJxHVDiWOy8DYIorEr57v2WCya+GusR2YbEpBau/XBysDvA
	kJkU0dPeA782E4wFFQ+r0U/sF2MiKlPIXEkUWEW73Ry03aqfIe+RNh4MMmO1fANX
	N1+cqJUuBvjX2CAcT63P/lirMmynynKvc12U+baQEj8/KpWuyGAn/CZ+WSktBc1p
	4DR6vWQ36N0CBQizbxim7mdDIGhyDRCOzRErfPXoOZwpekf1Tn26aT7mLaC7hrQN
	gSpd968bRHoRmL4nWbNH3Kn7ZhvBvZ0XtEeeODpA4bSHSCEpKFlZVs/ZhhN5gmkO
	b6GzQQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj35mbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:05 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso1870477a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245165; x=1797849965; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
        b=ZK3iT+04OwcjhUbyneIlP0HWmoliwfZ4hW8GMYGX8iSXoWe8Pn9uh6B5cElXN/Y0It
         FKrkczESo7Ew+Xz9R4VKc89V6dBstuCgIoXPDS8BrY6/MdaPGTOBzbr6+NYgwtrd5HtX
         aZDdEw6unF4GfA3hO7s68DthIGfGKx8PgCVvUa5dAExzRn4ZfgHMyXduTsIis8nbeChO
         rc+4RYMZTZ0HRrFwtk0EIMOlmPCc0CJZH/fDCXWxrfhj88lh8EtdHRtPLO3X+yzyqaRr
         Dmd0SPu/r9qZolEHK9i+aFCARTzkW2a0w9nNlgDmBPqrBoiMhDJydHnOinaRx6NaD7U/
         XKRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245165; x=1797849965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wc2h96TyIfkd1W4LBtTXgqFo613V0S0wYut3G+LQfUo=;
        b=Wxi8RIu63Y6YUQDETritZUs6ddw0/RIrsEEBqp7mqbF+YiXtqYU5nEnJ5i3tlwAtlN
         oU37e/G0DAG7GWrfUjpLSpZKz4ldHoJfLcKnNrii1YNti/fJoEIW0+OZvc5irwt8ALKE
         XbS5SnCZhfuMacFVqblyiCSNbihWRpu1cB21V3nwHKDywvybjmjj/YwPU/3g1DBdN4YA
         uvuqYpPFwvBejF+ZjWk5y9cP0JV+IpidIbvcrCezaPDiz5ejDQL2hBHsN3wmK4F1ICOd
         5DY4YS6G4SK8gvo2HxJu/jS0CFrGj6dbkHx6hG5Hvf/37lcJa0C1ppJKgpt/LWgWjkNW
         bJWQ==
X-Forwarded-Encrypted: i=1; AL+hErGJ8pWCkwRFkRBSv3GguTIezAQPTVZKRwJmgENphrxV70HMADG593XsLUNhyxArX/OVg7xsZdGxc+4JsKuHXH5l@lists.infradead.org
X-Gm-Message-State: APuU4Z+ACVOxRHEUi8YJi9R3v0PddET82Fr3JIFItPNgJbwTfOaPedHz
	JKMm6VREk5TQynLM3JZviNAgwbGiwasLVA7cZuP4JdLVmoVntulXhEc4YAAsOGUTBkVjAMokNSs
	3sbb8ThkS1Qngm2h3wWtXH5VmebveEBj/9FoYRgMdcrSdWQueVAXO3T8u4bXL71q8YUx3o6qm97
	VBjQ==
X-Gm-Gg: AZFdTZf7a+uxhA0bD1sq1ghbCpAoOJMi9Gv+s4Nk0u5BeTcJWDr726Jz1MzkeaR9bpX
	86rLhhIgxN+5GBW1gIc55cS2oGST2QdRqk08xJ6n1uonVcFXlLiHc0eNh6tPAokliONOEfxgKrX
	UY/A5Z2di5qbu+xUZI7XAaJlrOpx55jfmWPv2nOANu6yXievGqZtFwIKy1TEmtEm9YGcnuOUuu9
	NxHmntBHbqXzX/M5pPn1ziGaZOoQO7dhVMjMMYTsdynpWJouguFrBPvRB+2tRrXt+Tj8CTbAmvG
	XaavyXhdYi3UONHM1tnDcOLqdWlgsaWeSKbRHfD8yB3Mqy7XEbtpkcf+tigYcfr4tX8dhFYmKwW
	DxO9X3fDSsrjf8cnemz2JdpzE6Z/6BqXgtf7MBS0VAPmUm2KF35mw5sa8iXtndXmlaBzRGv3qKG
	CpvGhsYNGOxtyoZse2286D8B9Oec+16iD7fd+ftnMbqqzvgrHkcw==
X-Received: by 2002:a05:6a20:10f5:b0:424:e38e:b872 with SMTP id adf61e73a8af0-424e38ebc99mr2341036637.12.1797245165101;
        Mon, 14 Dec 2026 02:46:05 -0800 (PST)
X-Received: by 2002:a05:6a20:10f5:b0:424:e38e:b872 with SMTP id adf61e73a8af0-424e38ebc99mr2341021637.12.1797245164602;
        Mon, 14 Dec 2026 02:46:04 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.45.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:04 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:29 +0800
Subject: [PATCH v25 3/8] coresight: tmc: add a function to switch the ETR
 to a free etr_buf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-3-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245140; l=4932;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=Yge28cDKPCPFpH8kU1rZDRIi/+dHGzJj9r+15dZ1FZc=;
 b=07djllTGCYSqEUc7C6JhyL4JtCoGYX81UH2hFwQgtVj4BGI3vOKunqMZYAGQmErP+dsntd/L2
 8VBaKFCFLpNCeSasHt0X0g6AfImVEIwJbjNJ0Gtwvov9pH5jYUB0QuJ
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: TLF2gkX7Ae_0y48vEXNMOy6r7cBqPnQH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXy6UHhoXhvxBN
 XC16Kdvpq0e5+Wul2jc+w231BNU27cDzojNLib4i22/AacvonFN6y0v5qmfuMY/r5CbmHCDvikj
 Wvh/u9xeucAGZoQYMQYKMyWKAoPd2jjSPi7naNraSrhpQJzzXs5Ot7kjof7jwqiX6eBoq9VuV2P
 thu4+dD0RGqdb0xeDFRmNCmDqkGIlNOkX351CBypLeEM5QqBQs4rjDC/x5JW5G3YPsS0i+RoK8B
 J9IT58k6i5BIfgud2ENz9d1iuPaGWH+KsMhifuIQiXwYvrWtpRutN6bgmjYs+/aD7tAzO8r1DZO
 C4tpCxnvTbEN/kPnXUO1+e2cWYD44dYYNwGjtbO4lVBtc62BKN+OLYOLvJKKsSJWwcgj7dvoGJs
 U/S8r5bLFp5PJ6W5fYXy/sPBlItSOBupAwk8qpQ7ScORVUcCEcbiCoxVyOPZ04YXNycCNgs8BT9
 gEC71z/cQxMepbCRmZA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1fc8ee cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=z-iXM9TJyjA7tvrExkUA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX4k1zV5pZAMZQ
 3DEKu/idFAhXbYYjSStBNBoNZ/6Qe9x4Jwo/Zo+fi4nwLOZtZWfLBvbN4jQnfTz2Zfh2W5NpS/A
 rLZL8DXHkSoHbVDhR/zQOAgQVCDihYo=
X-Proofpoint-ORIG-GUID: TLF2gkX7Ae_0y48vEXNMOy6r7cBqPnQH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024606_948820_139D2B76 
X-CRM114-Status: GOOD (  29.55  )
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

Add tmc_etr_switch_buf_node() to switch the ETR to a free etr_buf of the
etr_buf_list without disabling the sink. It returns the node of the
switched out etr_buf, so its synced data can be read while the ETR keeps
tracing into the new one.

Stopping the ETR, swapping the etr_buf and restarting the ETR have to be
done in one critical section. Otherwise tmc_disable_etr_sink() can run
in between and leave drvdata->etr_buf out of sync with the hardware.
Provide the sequence as a TMC helper, so callers don't need to know
about the locking of the ETR state.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 71 +++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 75 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 03eead4176d2..774f02898545 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,77 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
 }
 
+/**
+ * tmc_etr_switch_buf_node - switch the ETR to a free buffer of the etr_buf_list.
+ * @drvdata:	drvdata of the TMC device.
+ *
+ * Stop the ETR, hand over the current buffer for reading, switch to a free
+ * buffer and restart the ETR. All of this is done with @drvdata->spinlock held,
+ * so it can't race with the sink disable path.
+ *
+ * Return: the node of the switched out buffer, or NULL if the sink isn't in
+ * sysfs mode, there is no free buffer, a buffer is of the CATU mode, or the ETR
+ * fails to restart. The ETR is left untouched in the first three cases. If the
+ * ETR fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	/*
+	 * The CATU is only programmed with the etr_buf of the CATU mode when the
+	 * path is enabled, so the ETR can't be switched to another one.
+	 */
+	if (!curr_node || !picked_node ||
+	    curr_node->sysfs_buf->mode == ETR_MODE_CATU ||
+	    picked_node->sysfs_buf->mode == ETR_MODE_CATU) {
+		curr_node = NULL;
+		goto out;
+	}
+
+	__tmc_etr_disable_hw(drvdata);
+
+	/* The switched out buffer is free again once it has been read */
+	curr_node->free = true;
+	curr_node->pos = 0;
+	curr_node->reading = true;
+	picked_node->free = false;
+	drvdata->sysfs_buf = picked_node->sysfs_buf;
+	drvdata->etr_buf = picked_node->sysfs_buf;
+
+	if (__tmc_etr_enable_hw(drvdata)) {
+		dev_err(&drvdata->csdev->dev, "Failed to restart the ETR\n");
+		/*
+		 * The ETR is not programmed with the picked buffer, and it may
+		 * retain the pointers of the switched out one. Keep using the
+		 * switched out buffer, so a later sync matches the hardware.
+		 */
+		picked_node->free = true;
+		curr_node->free = false;
+		curr_node->reading = false;
+		drvdata->sysfs_buf = curr_node->sysfs_buf;
+		drvdata->etr_buf = curr_node->sysfs_buf;
+		curr_node = NULL;
+	}
+out:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return curr_node;
+}
+EXPORT_SYMBOL_GPL(tmc_etr_switch_buf_node);
+
 void tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 {
 	__tmc_etr_disable_hw(drvdata);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index ff2dbd85415e..917f88ccc00c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -212,12 +212,15 @@ struct tmc_resrv_buf {
  * struct etr_buf_node - node of the etr_buf_list
  * @sysfs_buf:	Allocated sysfs_buf.
  * @free:	Indicates whether the buffer is free to choose.
+ * @reading:	Indicates the buffer attached to the node is being read by
+ *		the user.
  * @pos:	Offset to the start of the buffer.
  * @link:	list_head of the node.
  */
 struct etr_buf_node {
 	struct etr_buf		*sysfs_buf;
 	bool			free;
+	bool			reading;
 	loff_t			pos;
 	struct list_head	link;
 };
@@ -467,5 +470,6 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 extern const struct attribute_group coresight_etr_group;
 void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
 int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata);
 
 #endif

-- 
2.34.1


