Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6AC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bu9i6EYn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqP4Yw8e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhH3ylFM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=; b=Bu9i6EYnGbLFB0
	xh8+/o9AnvRtMkgVqRnM9uUJsrLr6LvuNhuhFDW4yQEMoVs+MyCzzZFXNRh8atNiuWFzpRy0Jfw3L
	6MFCM6q9Bf/FI2CHugVEZial50DsE4Y/gf49HpqcA40OOpLgsLo9KI7sQ/suN7Y9SOIa3jkFn/i4m
	nI6JqDbmSceqT1PMyse7K6gzQ3weMB9jJ1T3T1ORoE5ehLHvx+4sgY4dGbrp4ZBdnKOMIOLbEcPRM
	iXKdS5eiCOXnOVZRxWdALM0+6zy1KXQnxIjIbG90QoYYnH1AzDPvvXtg5dQoXtaKd355ZwLG3ADQU
	BZBKlbehk/mbmtRds8jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQN-0000000CS6m-0SPn;
	Wed, 16 Dec 2026 05:19:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQI-0000000CS5a-1dps
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:19:31 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bDsI2548832
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:19:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=; b=bqP4Yw8e/5Wly2dt
	UTJNCZcivJlNMVXZWq7chdg80Ei+otB/4TaEiyVDSz+/6Fdh/KEj5BYrcnOoJGAD
	KpJrkgU2KTsrsEBOWSH9zJpizUglN3o7BLjdE/vKg1EJz8RvqMOQL10cSK4obcAD
	Qs+MnjWxnkRYS6IXDpIxf/T1naDZ7+0R4KhCQJUZ9Eq2Jcz/tTZC/V7yeH6VS750
	Dm9C2nRftuEoMiPChloc4VEBs4Fbt7zzzXr9MyIa86bNJ8otM132ZAPg4wyrIAzc
	hr0D5B/n+wngFoKUyw7cJtXJswCPS7COGZXTMv88q8GzRnHbjOqo9xM+KNlkMlSe
	xr49zA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh0ub9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:19:29 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1662979a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398369; x=1798003169; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=DhH3ylFMduarP27pVYv/7i4QDMxRUzs85j4ab6PJlcxb5L06SwK0fDsAl/QRoEQJ6S
         iXeBrsUlOiu+aY8WPDCS8vHTR8DExy+OQwaqgqlxDgzByOEPLYrFE1GPphRso9kNNj0E
         XQxavimhS+zcZ6KZfvhWP5csKgXvNzyK0RPb0yP7oVIHNh7hgqF6aO911COps143kkb4
         xr/0/XyAeCfdFk17YK9ArNknmDCmpHrM0o5MmP4pZIOTCTuVR7fSH0gqAWImhfgiPuho
         zlnhL8iNB8o3jwa/J2hhLrVXkLFu6j/frlrtcsuLYFdvVZhOVwTcQJBF083A21GHGL3n
         ucow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398369; x=1798003169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJH+j9C7zJPXA1uYr0EInQ96vsZsrY5G/rkCE9RX3Rg=;
        b=dDn2uHZa7C3csMCODvqIPdjA98LIPCV8ENmYtKXGIWuFKYoc+bYcG1t+aXoPMpZJJe
         HejWjENsd5sw/XuEER1GubGZKY6Jyd+OpKDLazB+I0d5WNUuOhZqWqXBD0rsN/kDv6/j
         m5zKjefOhOkfT2LJChRt6mw6giusWSx564vYXlhxsKN0dai3w8loI8BhCXjvPAOppNBp
         CM+hrkgPznSaG3p6WXNyrxc3PwichYg6gCAlNZOiMBnPjKJI8D0TM/1Rb6Zf1Vs1D5my
         f4QltIB6yYQW1X6C6G36r9mXLueEI0Ij8hWXWP07/08emcLu8uK9yTYlBzATCKWiXg6n
         CZqw==
X-Forwarded-Encrypted: i=1; AL+hErEeb6D6y84K8The7oJVMYUNH9U06kEKl9l3M3LDGYki7mZclKALy+wWVmUGVkzGSkijw7EFR6vTZ3TqRyxRdgFq@lists.infradead.org
X-Gm-Message-State: AB4q+uHe31m2RzJoNaAIjBDsr3hMpBPaypVS3BOveOiT31NHK1wlWnPj
	XDT9bW1W/A7tLrXGgTp+8+gcneNd2EgfHL2+60gspGRHes6u8VpVss03PyBQvhB6rmdy/9SA68X
	4ctNDknAG/kD4EFmbXtjybDObuBxKfdJAsWOkRL1BdnEjxHWOB6mTxqtO6eeqzTbOsvU/TZ0aW1
	XJgg==
X-Gm-Gg: AZFdTZe//2g/z/BkeKE1md1PNp/d+zBpCq7LTPVk0kvAhVdPOXwcM6xWPezJ4nxVIIa
	hNW43lYgi8wtCyZWi5oYBgUpT3cyYSDerXmPpWN8gV4v43fSKqObTVaOXoho3ep7puYG3aSI8a7
	Mr//amZJ6n7ji2mhvXboDD7NLsP5k2/6EAzldcjF27K8PA20Np7s1mIIaQqfxobTYgVPN5xtY9g
	0kfl7HXxtubt1jQzSAJRO8YBxyzDwQzvrfV/GXHhToF46bN45nrJkb/f0y7Tg70Ivu/1eDoNsvO
	IJnI4k98f0fcuDpPmMiWzu381jKUkgjDEkFnWOv5aFp1EBxEg7OqPksAqFSsjXZwaOQbDkDUXOi
	Z6KSvS24+vD2IDa7J9Go1PzYKaXyobFizwyJmdG3JRu2Gvnc9MXFwegJhlXM3SfT3whGY8pAAIl
	KGUBeXoYSKwQDVJAbN3EI07ua/vgXDuf5DOqxWj87O29YsKI/LWw==
X-Received: by 2002:a17:90b:28c4:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b94619e00cmr1357394a91.42.1797398369204;
        Tue, 15 Dec 2026 21:19:29 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b94619e00cmr1357378a91.42.1797398368721;
        Tue, 15 Dec 2026 21:19:28 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:28 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:51 +0800
Subject: [PATCH v26 1/8] coresight: core: refactor ctcu_get_active_port and
 make it generic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-1-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=4218;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=MLMwyFSNJ+pX2r3x0vrm2f0/gbZzEEvV6rm/bG2NPwk=;
 b=u3LOmqDd4LMOdiOz5wooub/wzTCq9mQYYyqAvQe9W6MVhxeWeYyEoDhWRkEEqEeFJ8TC67Mrl
 ZlN+9KbczXWBGBIt55Fwi04iNYHkvxw19BuhPCtEK6UPv6s/RM5Gnzf
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: -9BFYiAcAQi0amvF36VL835n3U9-pwA8
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b221f61 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=X2OR_xvAb34U3jR-9o0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: -9BFYiAcAQi0amvF36VL835n3U9-pwA8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXwBL/YPWdlWp1
 q5gRM500CktRSKTc646eMV1s4rcyrwhe8Uo7uyN0NV7ah8jiYCIm91L0vnNoWM6mznBhH0nYogY
 qUb9Nb0OJCXQaltgFewNJ/MN/CzguIc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX8kWbhq2WcoNh
 rLnFF1+iOvTiABojzMAiRbtDd0n9zlGF6SB82ifQngNyHjGVlJVxUyGz+acjgn1uM2ncvv1EFc9
 nR3lCLLrJaiPOn9rgxnpwrMmIz3uzuZVA6HsrPvS4mh1JZxKtEpOa6oNg9pU3GVMx93OQ77NOfp
 2OdplJdwJOAw8iY+tgyxmV83Fzu32CSxbmos2++IIB0pmCoGnHAJTtAhi/Q2DuOMkA85ExvkZmV
 ZJ646cRsfsHyOaJTYEYBYxYt7DqeOduVu6YF3O+iRIiSQoon7ctkdB3QFkqljUNAIlpV04Mc55I
 q7xo8zq/5P6nuvQhyNVx3v25z4GH0fPCbkWNXrVgnghbcqZHLlaVV7EZuTShG6e3jm3GNw1Ffxu
 DrmIYj8dIdTfqiHi5oV9Q3rzuLuMTldM4UF3ZU5Pyl1ou5x4I147adQzFMGCKBfGK3iUeDFYZ47
 SVqxPYCjwIWpaLdhy/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_211930_467948_63E38B44 
X-CRM114-Status: GOOD (  23.11  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


