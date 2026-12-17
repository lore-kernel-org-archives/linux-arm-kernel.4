Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D111F606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4OxUkKnS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvWHWQ+0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YsIZQr7E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=; b=4OxUkKnSn9yhwZ
	2kzIYAWHIWn/OtHjCGDkp4TPMEcVs5IxkJpsvJ/Jc7LyI5VMcY1+GAdAVXrwrS1ZhtVaqW9+Fiqug
	WM0dPZ6zxsEndobOXEA4TC7U41Hahn8jVJebKljsU5/KMxOC+FvtZtyTdDU7qs/AOgR4Xl2hM+D1G
	Ie+TU8IIEF9BWAO4chx+yMLvB5z9bgsMX6hYdpZ8MfmKvas/nLzputDztW7i9gsBXt72ju+xTea17
	s/7almXSohwEV4PkrLfMrVzyFLOXqpJKMnJoUNBrp5XybON+j4BqCRKk5quIYNQ040Lr1FgFJoqoy
	is65bWkfTqnBFA1mP/uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8LY-0000000GMUq-3PNY;
	Thu, 17 Dec 2026 10:04:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8LQ-0000000GMQ8-30gL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:04:18 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bwx14127806
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=; b=CvWHWQ+086Ad/pIl
	jo49+jf+V6C8qPqBsNoJsOVnuCjrsmMmMLsNVbIs7Oq6oAEtTjgz6aaan4vgHDxX
	uRcKUcY4d6WjEvCVlxB+NBhAGclN1kI6XMfAX9+ZsnW4JOnuksWmY+oA3+nF0ycX
	QT8Cw83YIHpbIwrKj3Cs0sORNGf8ysCHe5Yelh6A+R/A9koQhcHYnSbPusaAHZJe
	wxS36+cJ/3N0OAKf+19gn6D1us0RUsgkFYlUnbk77gcqI4KElxWQ1uN9+p+YYv0R
	trq+ULqb19JxLJuyzELues48nCA8yKuSRuKZ9LxY6pcXiMtZ93D2I2DAB5syylnX
	tupZ5g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rku1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:15 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1a5506329so7194825ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501854; x=1798106654; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=;
        b=YsIZQr7EAiVRxIWfDKwIzTyOTw9Kv0ewLrV1q9XVD1soV2iY2wYSfDCYs933Q66ISw
         L4QyNOA/8GsGMjXTqnmYt6TlKN+0VjMLWQzHds6/GV87TBvpfbkcYKpr9kskRBG5gyTn
         SxO5ypjHTEijmAWJZZoQ6cJrRvG4ZkHT1uV1wCXnegbDG0nxTFYTOVxf6DqtAOKTn3/S
         q5Z4zBxa0qZx31uTAbdPuVDauvm972EA59pItYkHqLLnLDBS8gPxzyjLx9ZEtmBt7h8H
         xR7HIiU1f6QV7EBoHYwZo83BDWnibCOkCHqi5HmGFXaOxiS27/txqwvUkPzBV3jhjOp8
         XkTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501854; x=1798106654;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=;
        b=BLnOqzvInMI2jPNvfROROA5h4Rr+8jt1RooqbI6DEhT0UrGzDXWcXV2fPrm83B/7yz
         pppMldxRGX5FSqakGr9Bn4vkvGi++2O+ZSYLkh4jfPWXqhbT5D6GRycNCSQWgBG6Mj8t
         FRRP869KxriWLQWaIMwNV94INvBD2XRZ1v8zj1Lq8OIX/C0YlZHIS9JJYrtTZrN/AljX
         Mjje8X3VMHp5RPe6CPx39Pp4vGT1r9rEKN6TwaIA3CdKmF0xn2s7/Js0Kh3p/5zBUjfl
         6bgiCLHgBbKJtEB4VelRayRqCBPK2VvNG+sp7udRiBcPOM44hIdIEHEQeAQATw1TPHbY
         bKjA==
X-Forwarded-Encrypted: i=1; AL+hErFypij8dW8tCJL7SGmRITHO5znCKOdOaPug/fstPKfukFNE0gTdjnEhPVsCotoChQub+LTeqsXUHzSwZ5zkPE2u@lists.infradead.org
X-Gm-Message-State: AB4q+uECqqB4BgB9I5cpVrDLgC1akGQ/1e0VU1A306ul2+ig7kXXS6vq
	iqjVjq1IYrcwDtBXizVLHuc0ZYibT+l63Y5Fd3uFlmbiuKJJkYsGdDDYzMzohr1AgpWbZevpM1L
	Qe3XEj+qMXsnsWXZT5dlntcApwz0zJIcU+r9RIVuD4D4qttBXAj6ZCwabVl4McYd9D4R2Iy6Ot2
	Zkhw==
X-Gm-Gg: AZFdTZcPPNHTuka0r8SX9ymL6+OSaEerDmxagPzSRmxIaB55EGv16d4KdlynHoNEN3R
	dXg69nmOkzbxzPZrSd0DNGPIO2l5wsA/8hCIBjQ/j+qhzCaDlSMlJsx2YTnPKj+uzNVSGpLvn5t
	gcjazUjQGRt/perVh/dsnMnkhKGbOommsVGqcRKbkgs6L8uVmnAKQk6z0nbTxAtyES8UkFkdznk
	kMUbWY4LSmshSsD3mlsPDGLic1Rg1C9q+DRnNCAkNWKEkqdxOJZCOlNP3vayZ+XKOx/Z/yWLyR4
	y3YBf1humwNU0R1LqHKsWlDq0RMcDv4tQI+azc2Jh8P2UJChXk0aYbI4dJl1q0Q2ES96pVLLiDI
	T1nDUr1ubAaf4Y/KQdHZKWkPx9Mp+p6VA5V4QQHvA+HSw5+hEUlAcyyAcxRTlWI2sfoPvrCQelT
	wiO7ZtvMbKsPSEDYGe/9joTTmGyQ63eaopkiK+PODSevSRhEPW9w==
X-Received: by 2002:a17:902:fc8f:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f548eb836amr10938945ad.37.1797501853978;
        Thu, 17 Dec 2026 02:04:13 -0800 (PST)
X-Received: by 2002:a17:902:fc8f:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f548eb836amr10938445ad.37.1797501853159;
        Thu, 17 Dec 2026 02:04:13 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:12 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:25 +0800
Subject: [PATCH v27 2/8] coresight: tmc: add create/clean functions for
 etr_buf_list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-2-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=11459;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=s4crGCpXF4sf2+elgOQIGdue0hTRhVgIAAghFwd12yU=;
 b=6mzWKQaGveDRROsofb8px8RtUjtIxOnxoff4whSHB96ShRS51k5ickulznS6EI54579Ghc5cs
 z2t4BvtwWUSBmQda6PpXNroigxcQ/R2WLOf4uANuWdyrqg5A+ANzffZ
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: 6as_rZ4297V9LkfqWH2mbfiXn0eKwkhC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXwkPiopUwVDLE
 4VTDYvJhrzILVrBwGzrd2z4JDTH/FGd//S2TAemo4tikZmdIhJwRHAbLVBDX/kFZyV27YNXKfP3
 J2yuGvEKGtiD1JUWv3QiPlLUHLD6nhI=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23b39f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=OORY7ou7Mq13ynqxED8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXyeXZFC8PzB5k
 HemIBKVqPnvCf7DX5V+hj6wi70M6QStyKtCDzNnJoWc7Sog5Z24TgJ+Mv2luK31vnVV+THMAQf8
 r4D8fYsrZLYjHUWStYtKOyicfAditIpOwYzYq8NVIDSrdeqRyjq1fAqh8GXM+KKBpH1iGnY9jIT
 NETr/6H4fy9CgM8zuhm0bVlpY9zANOUqaBYX27EnyG9jOJUJZ7XF7Oc7guC4ByWvS1ZHpXNmmG8
 sJLa3wcXPgpacJbQnFzQWZwX9v96xN+oRsZI8FIhk5mqbTfpI157q7K5IlQvQdveZuNfwbd9ZfP
 o0RqDWW+qHXnm5rwifm6YzUyinUE5png91fSbyG5Y2Ay6aa26yPMKGwnjLGZDeT11usdbqcmJCd
 DVewVTDa5utzMJGn1gJTnEZoS21e6FATryOGHhD92VSSJ9DZSvNfqj1Z4ohy8e6HqCde4rnexy9
 CFjala5KJawJiETmVgA==
X-Proofpoint-GUID: 6as_rZ4297V9LkfqWH2mbfiXn0eKwkhC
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
X-CRM114-CacheID: sfid-20261217_020416_876249_D4382798 
X-CRM114-Status: GOOD (  34.25  )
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

Introduce functions for creating and inserting or removing the
etr_buf_node to/from the etr_buf_list.

The byte-cntr functionality requires two etr_buf to receive trace data.
The active etr_buf collects the trace data from source device, while the
byte-cntr reading function accesses the deactivated etr_buf after it
has been filled and synced, transferring data to the userspace.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c |   1 +
 drivers/hwtracing/coresight/coresight-tmc-etr.c  | 206 ++++++++++++++++++++++-
 drivers/hwtracing/coresight/coresight-tmc.h      |  20 +++
 3 files changed, 225 insertions(+), 2 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 0ef4b817b297..dcb2103bdecb 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -835,6 +835,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		idr_init(&drvdata->idr);
 		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
+		INIT_LIST_HEAD(&drvdata->etr_buf_list);
 		break;
 	case TMC_CONFIG_TYPE_ETF:
 		desc.groups = coresight_etf_groups;
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..c32cec14477d 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1268,7 +1268,9 @@ static struct etr_buf *tmc_etr_get_sysfs_buffer(struct coresight_device *csdev)
 		raw_spin_lock_irqsave(&drvdata->spinlock, flags);
 	}
 
-	if (drvdata->reading || coresight_get_mode(csdev) == CS_MODE_PERF) {
+	/* The sysfs_buf is owned by the etr_buf_list, don't replace it */
+	if (drvdata->reading || coresight_get_mode(csdev) == CS_MODE_PERF ||
+	    !list_empty(&drvdata->etr_buf_list)) {
 		ret = -EBUSY;
 		goto out;
 	}
@@ -1918,6 +1920,205 @@ const struct coresight_ops tmc_etr_cs_ops = {
 	.panic_ops	= &tmc_etr_sync_ops,
 };
 
+/* Free the buffers owned by the nodes of a list, and the array of the nodes */
+static void tmc_etr_free_buf_nodes(struct list_head *head,
+				   struct etr_buf_node *nodes)
+{
+	struct etr_buf_node *nd, *next;
+
+	list_for_each_entry_safe(nd, next, head, link) {
+		list_del(&nd->link);
+		/* The buffer is NULL if the node doesn't own one, which is ignored */
+		tmc_etr_free_sysfs_buf(nd->sysfs_buf);
+	}
+	kfree(nodes);
+}
+
+/**
+ * tmc_clean_etr_buf_list - clean the etr_buf_list.
+ * @drvdata:	driver data of the TMC device.
+ *
+ * Remove all nodes from @drvdata->etr_buf_list and free their buffers.
+ * If a node holds the live sysfs_buf and the sink is enabled in sysfs mode, the
+ * node is removed but the buffer is not freed; ownership stays with
+ * drvdata->sysfs_buf.
+ *
+ * Locking: must not be called with @drvdata->spinlock held. The spinlock is
+ * taken internally to serialise the @drvdata->sysfs_buf accesses and the
+ * removal of the nodes against the ETR sink enable/disable paths and the
+ * generic sysfs read. There must be only one owner of the list at a time.
+ * Must be called from process context: buffers are freed with the lock
+ * released.
+ */
+void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *next, *nodes;
+	LIST_HEAD(free_list);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	list_for_each_entry_safe(nd, next, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf) {
+			if (coresight_get_mode(drvdata->csdev) == CS_MODE_SYSFS)
+				/*
+				 * The sink is still enabled in sysfs mode. Keep
+				 * the live buffer owned by drvdata->sysfs_buf
+				 * and only drop the list's reference to it.
+				 */
+				nd->sysfs_buf = NULL;
+			else
+				/* Free the buffer below through nd->sysfs_buf */
+				drvdata->sysfs_buf = NULL;
+		}
+		list_move_tail(&nd->link, &free_list);
+	}
+	nodes = drvdata->etr_buf_nodes;
+	drvdata->etr_buf_nodes = NULL;
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	/* Free the buffers and the nodes out of the lock */
+	tmc_etr_free_buf_nodes(&free_list, nodes);
+}
+EXPORT_SYMBOL_GPL(tmc_clean_etr_buf_list);
+
+/*
+ * Check whether the live sysfs_buf can be wrapped into the etr_buf_list.
+ * Must be called with @drvdata->spinlock held.
+ */
+static int tmc_etr_check_live_buf(struct tmc_drvdata *drvdata)
+{
+	/*
+	 * The sysfs_buf is in use by a sysfs read session, or the list is owned
+	 * by another session.
+	 */
+	if (drvdata->reading || !list_empty(&drvdata->etr_buf_list))
+		return -EBUSY;
+
+	/*
+	 * The sink enable path reuses or frees the sysfs_buf of a sink which
+	 * isn't enabled, so only wrap it while the sink is enabled in sysfs mode.
+	 * The mode of the buffer may have been changed since the sink was enabled.
+	 */
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS ||
+	    !drvdata->sysfs_buf || drvdata->sysfs_buf->mode == ETR_MODE_RESRV ||
+	    drvdata->sysfs_buf->mode == ETR_MODE_CATU)
+		return -EINVAL;
+
+	return 0;
+}
+
+/**
+ * tmc_create_etr_buf_list - create a list to manage the etr_buf_node.
+ * @drvdata:	driver data of the TMC device.
+ * @num_nodes:	number of nodes want to create with the list.
+ *
+ * The nodes are allocated at once and the buffers are allocated first, and
+ * added to the list in one critical section once the state of the sink is
+ * checked again, so @drvdata is not touched on failure. The live sysfs_buf of
+ * the sink is wrapped into the first node to preserve the captured trace data,
+ * and the buffers are allocated with the size of it.
+ *
+ * Locking: must not be called with @drvdata->spinlock held. The spinlock is
+ * taken internally to serialise the @drvdata->sysfs_buf accesses and every
+ * update of @drvdata->etr_buf_list against the ETR sink enable/disable paths
+ * and the generic sysfs read. There must be only one owner of the list at a
+ * time. Must be called from process context: buffers and nodes are allocated
+ * with the lock released.
+ *
+ * Return: 0 upon success, else the error number: -EBUSY if a generic sysfs
+ * read is in progress or the list exists, -EINVAL if the sink is not enabled
+ * in sysfs mode, its buffer was replaced or a buffer is of the reserved or the
+ * CATU buffer mode, or the error of the allocation.
+ */
+int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes)
+{
+	struct etr_buf_node *nodes;
+	struct etr_buf *sysfs_buf;
+	enum etr_mode etr_mode;
+	LIST_HEAD(new_list);
+	unsigned long flags;
+	size_t size;
+	int i, ret;
+
+	/* We don't need a list if there is only one node */
+	if (num_nodes < 2)
+		return -EINVAL;
+
+	/*
+	 * All the etr_buf of the reserved mode are mapped to the same reserved
+	 * region, and the CATU only translates the etr_buf of the CATU mode it
+	 * is enabled with when the path is enabled, so neither can be used as
+	 * separate buffers of the list.
+	 */
+	etr_mode = READ_ONCE(drvdata->etr_mode);
+	if (etr_mode == ETR_MODE_RESRV || etr_mode == ETR_MODE_CATU)
+		return -EINVAL;
+
+	/* Keep the buffers of the list in the size of the live one */
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	ret = tmc_etr_check_live_buf(drvdata);
+	if (!ret)
+		size = drvdata->sysfs_buf->size;
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+	if (ret)
+		return ret;
+
+	/* We know the number of the nodes, allocate them at once */
+	nodes = kzalloc_objs(*nodes, num_nodes, GFP_KERNEL);
+	if (!nodes)
+		return -ENOMEM;
+
+	for (i = 0; i < num_nodes; i++) {
+		nodes[i].free = true;
+		list_add_tail(&nodes[i].link, &new_list);
+	}
+
+	/* The first node is for the live sysfs_buf */
+	for (i = 1; i < num_nodes; i++) {
+		/* Allocate the buffer with the lock released */
+		sysfs_buf = tmc_alloc_etr_buf(drvdata, size, 0, cpu_to_node(0), NULL);
+		if (IS_ERR(sysfs_buf)) {
+			ret = PTR_ERR(sysfs_buf);
+			goto err_free;
+		}
+
+		nodes[i].sysfs_buf = sysfs_buf;
+		/*
+		 * The buffer mode may have been changed, or the CATU mode may
+		 * have been used as a fallback.
+		 */
+		if (sysfs_buf->mode == ETR_MODE_RESRV ||
+		    sysfs_buf->mode == ETR_MODE_CATU) {
+			ret = -EINVAL;
+			goto err_free;
+		}
+	}
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	/* The sink may have been disabled or its buffer replaced meanwhile */
+	ret = tmc_etr_check_live_buf(drvdata);
+	if (!ret && drvdata->sysfs_buf->size != size)
+		ret = -EINVAL;
+	if (ret)
+		goto err_unlock;
+
+	nodes[0].sysfs_buf = drvdata->sysfs_buf;
+	nodes[0].free = false;
+	list_splice_tail_init(&new_list, &drvdata->etr_buf_list);
+	drvdata->etr_buf_nodes = nodes;
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return 0;
+
+err_unlock:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+err_free:
+	tmc_etr_free_buf_nodes(&new_list, nodes);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(tmc_create_etr_buf_list);
+
 int tmc_read_prepare_etr(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
@@ -1928,7 +2129,8 @@ int tmc_read_prepare_etr(struct tmc_drvdata *drvdata)
 		return -EINVAL;
 
 	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
-	if (drvdata->reading) {
+	/* The sysfs_buf is owned by the etr_buf_list */
+	if (drvdata->reading || !list_empty(&drvdata->etr_buf_list)) {
 		ret = -EBUSY;
 		goto out;
 	}
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 319a354ede9f..ff2dbd85415e 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -208,6 +208,20 @@ struct tmc_resrv_buf {
 	s64		len;
 };
 
+/**
+ * struct etr_buf_node - node of the etr_buf_list
+ * @sysfs_buf:	Allocated sysfs_buf.
+ * @free:	Indicates whether the buffer is free to choose.
+ * @pos:	Offset to the start of the buffer.
+ * @link:	list_head of the node.
+ */
+struct etr_buf_node {
+	struct etr_buf		*sysfs_buf;
+	bool			free;
+	loff_t			pos;
+	struct list_head	link;
+};
+
 /**
  * struct tmc_drvdata - specifics associated to an TMC component
  * @atclk:	optional clock for the core parts of the TMC.
@@ -245,6 +259,8 @@ struct tmc_resrv_buf {
  *		(after crash) by default.
  * @crash_mdata: Reserved memory for storing tmc crash metadata.
  *		 Used by ETR/ETF.
+ * @etr_buf_list: List that is used to manage allocated etr_buf.
+ * @etr_buf_nodes: Array of the nodes of @etr_buf_list, allocated at once.
  */
 struct tmc_drvdata {
 	struct clk		*atclk;
@@ -275,6 +291,8 @@ struct tmc_drvdata {
 	struct etr_buf		*perf_buf;
 	struct tmc_resrv_buf	resrv_buf;
 	struct tmc_resrv_buf	crash_mdata;
+	struct list_head        etr_buf_list;
+	struct etr_buf_node	*etr_buf_nodes;
 };
 
 struct etr_buf_operations {
@@ -447,5 +465,7 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 				   enum cs_mode mode,
 				   struct coresight_path *path);
 extern const struct attribute_group coresight_etr_group;
+void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
+int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
 
 #endif

-- 
2.34.1


