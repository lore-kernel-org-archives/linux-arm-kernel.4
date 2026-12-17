Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2A6606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4C1IaI94;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lHoa/GjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2yEN4v7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pn3+hiKVkSOuzAw78Z7XaqTXbo2Nh1kez0AwEhZTweI=; b=4C1IaI94aefDS6
	QCkZvfMSKpROQRXV5gQrLyanR0fVkBKF/PdruM5LANKjP5+5jjqbPyvnjglBvZ+g4+2yeFnJOqtNw
	V5GGlVMxWN2wK+b71jANcOwyZouNgQamzDL1U/vxZScDPpaO2kALdPvH88XxP1kQv9/qbeCKjYLz4
	aylyay7xbwPn+/UMzR/We1UpkDJ86ij07Ip7brDSjL7KU5fGka4xNxvSJnNCY3cP7S/xCNyMtmpBy
	nRxjIVNvJ/aA1fpNJc3amfDTAV5Vxf/KB2qUOmb8abKbNyvFl67BlkUEWxgMYWKW7eVxWz+1QKv3P
	R8zOUjxqE2bC0DcDPbHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCce-0000000H5cZ-1gBY;
	Thu, 17 Dec 2026 14:38:20 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCcV-0000000H5ZJ-3XFV
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:38:13 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHEVL903327910
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Pn3+hiKVkSO
	uzAw78Z7XaqTXbo2Nh1kez0AwEhZTweI=; b=lHoa/GjKfr4XIf6QBqC9I2mmD+S
	GdSwZQ+YwRfMNqy0k49p9sBDNdSKSh7l4FwbkiNETiO4wBPYZDMtzBU4kUQ9kzu5
	hp24z2PBj6cyD4ck/Z6Ye3lYbVKLhF0brgYossDMq7qZEznhj0VgjIiuLknJiyYX
	mLh7XbBAWjjL/XpFzRyP30GAoFVhtUJ6/RUwabsVnyIDnoMxIqQ3jjR8JVOwbC/o
	UDeWVdYI1SwnfDAigz3pgMYAEBkGzOzw1yOf3srqG/6kcsAzZtradySEW8NeYJFH
	p1fv1N8yC3Der+Q/cnVW3FYrqM9z5IBQi3uwVkwZ/yM8Xp/0/5n93I+LnaA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwr16t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:11 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5ffcf15feso316193c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518291; x=1798123091; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pn3+hiKVkSOuzAw78Z7XaqTXbo2Nh1kez0AwEhZTweI=;
        b=Y2yEN4v77IYFQmGevW1D+GkxA0sq1WXiez3MlNyYGnbD2Hz83NHa0Fe+O6I6MU+ZGW
         I4Yu6wWDLfU5i+/fQzbwdOuW/gLvfjiNpgvA1Epukr94LBgBT556UYz642r0+3ktaabT
         mjQeYD9Bo45jfUMbivco0l6fZsz3yR3sq0I/Q5MXvFXcqjpr3Fjmhmam6c3L5ZswDUdf
         iCqgFYA9nBx82/gNmU2+xP6VFjBSu6TBP2Kp92+5+Pw2UNKXnp4+aOlz4XWHRPcdvUxX
         aR4mjT9UmSHbXC3CWpK3/XhnteTwHfeQrPZ9o1/7mepmT7iv+Ul4oGKTVl0AJqQZ3Mfa
         vh3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518291; x=1798123091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pn3+hiKVkSOuzAw78Z7XaqTXbo2Nh1kez0AwEhZTweI=;
        b=MISX9W6B97YYmV9jq3621lCu3682cYdCN2u/rETA4qdyBz/qYgdEjZ0ITtplT2wGKd
         Gq31bZihLSW/BO/XW9IyiNVH1OrUhmN89CYNfyfRt8pc/hHd61wI/jvKVbLlwDUWmpT/
         4oQuiWgdkx2Thf1R0U9k+7S5pAgDqnmbeBFiUzHegyAASfplB+pZAZi9enMvl4gnwxto
         7Spx9dQWYUiP2sxYaWVdSy04/WbazZ1e6WZ+JTCEUVPDB9ldpouUXgG0csMG2axcyn4k
         LFUbFiPpDJhqNk6P0/lSYhkEA5yngl+MzVxU9eq2wtrVOv1eVEG1So/MHOES61N4dTQS
         t8Ag==
X-Forwarded-Encrypted: i=1; AL+hErHJnXF7FqhKLtykvrkkWvhxTRhYR4iyb8oGWf+Ynl6WcdeL3wC1g66mgB9T93irT262I/SNNgKP8lhyRijLUZAa@lists.infradead.org
X-Gm-Message-State: AB4q+uGgyib7VTJFuQuaet4HkGo8STOh69kXp69JnLzZHe5zN5wO5EDl
	vqHWg+9z00sjrK35OFwA5TJqFZGvkfONf6McLtKr5Wdb3kF7bkdm9DOVw40F0v0vO/7pctm3oUS
	TgW6bdKeP4yf+7MWtbbaHh+evciFYnVBoHnbxmyafgLGjAhQZsLnModdJnxvDYu8bt0zcNWheVG
	pV7g==
X-Gm-Gg: AZFdTZexOBqQAJdQxVCk+rLbAsuWcRTtEwbymDMapDIPoy/trkcpQc+qpUD/DJROXYg
	PXCYBVKCBR4ALcduR9dV4lAAQaJJkGeYa8Unp+x4q0XulxI5j1qg9hTeIiHhAO2urFEPhtruFrQ
	UQtuqJNycJeOfMFByWjN3pkan0ldMhmEu74bNeUBNxHaX4k5XaHje4K2xlVie/eNL2TvVttlXH+
	PzmEyIlRuVbVvQpUnXEl/UqdO6L3X2wWRHUGSu6qMKyXuHqWCYGLD41rx0OANTD8klqEqVsTXiZ
	oeMWrFTwEb+LwTxrSYehwjsiGcrEzVn3rINsSGJjsOvevzdv9ABgee5Lt+bE2sgRF0CvMkSJtWo
	fqRWsC7YbcSggvbPu3xiXEp1LWO56EKcMSiQsXrXvcTlhgBX8LLEygR6NbCqjfKpSKeLGORh5Vz
	T5iOv7n3blCSlPLmCAgBJXMYz9M2z8niTSgiE=
X-Received: by 2002:a05:701a:cc61:10b0:1b5:1a6c:af64 with SMTP id a92af1059eb24-1bc086fe1famr2015272c88.17.1797518290358;
        Thu, 17 Dec 2026 06:38:10 -0800 (PST)
X-Received: by 2002:a05:701a:cc61:10b0:1b5:1a6c:af64 with SMTP id a92af1059eb24-1bc086fe1famr2015235c88.17.1797518289713;
        Thu, 17 Dec 2026 06:38:09 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:09 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Yingchao Deng <yingchao.deng@oss.qualcomm.com>,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        jinlong.mao@oss.qualcomm.com
Subject: [PATCH v11 3/5] coresight: cti: add Qualcomm extended CTI identification and quirks
Date: Thu, 17 Dec 2026 06:37:55 -0800
Message-Id: <20261217143757.1367045-4-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfXzuC4fvS32fBW
 JjwUMDCjo1mm1fjhQTzwkubFqFJX9BG9zp9DbwORYo9RZNngTA+6OlcWdrMtGFSFXydGym2YV9K
 l/YsorkmhSTgMbrYKH5QS84GBaf+7ho=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX427IqXPChpwe
 gc4R4hZD9lYmM76DKRNXYwKPHRoGhcxL4IGwxkkon4P4LiKuYYfHQ7A5OOrMtkuzNJLHsKKzsKh
 IysWMIcMQM4rmmYfE9IrId993hOkrguRXBNMRAIF6T2v4sskvoFtjF+mSVEkkSts1nmv5B1o5F8
 YrBkxs70dhW39GY/XJykso0oof57aembzdRL0aaotQ3H3oIMtCzS+DAYPx9nFUiuI7L9kCWrZ5i
 ZwRVn9G+1ZDyLhhfuWxaKnCL3Bk7XtisAW9qAGc63zioBhR2sxiPgGiQJHNQU+d23vtMzJoNvC5
 1PSqGm+X2CajxsC5cTFilFLEXDLd5/RTQJrGYkWFqKz7bNYRDaDfGPQwpsY4gmHWdsSWEa7NUm5
 L7SXhzrf/Cwtchs1afPGJF1nHfNkOsieQF4DJYhJVjz+2Z8At+BSRrgio9W5kjT75sqUdM9WUmK
 E45pGgC0dYrpXrRMhFQ==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b23f3d3 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=ladfeVqpya4hk_f6tOwA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: BRrtbeqSOETBGCKEqh1_2LyGaYNj-iVW
X-Proofpoint-ORIG-GUID: BRrtbeqSOETBGCKEqh1_2LyGaYNj-iVW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_063811_889101_EFD0F130 
X-CRM114-Status: GOOD (  26.88  )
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

From: Yingchao Deng <yingchao.deng@oss.qualcomm.com>

Qualcomm implements an extended variant of the ARM CoreSight CTI with a
different register layout and vendor-specific behavior. While the
programming model remains largely compatible, the register offsets differ
from the standard ARM CTI and require explicit handling.

Detect Qualcomm CTIs via the DEVARCH register and record this in the CTI
driver data. Introduce a small mapping layer to translate standard CTI
register offsets to Qualcomm-specific offsets, allowing the rest of the
driver to use a common register access path.

Additionally, handle a Qualcomm-specific quirk where the hardware does
not implement the CoreSight Claim tag protocol. Instead of clearing the
CLAIMSET register at probe time, bypass the claim/disclaim operations
entirely for Qualcomm CTIs by wrapping coresight_claim_device(),
coresight_disclaim_device_unlocked() and coresight_clear_self_claim_tag()
in thin helpers that early-return when is_qcom_cti is set.

No functional change is intended for standard ARM CTI devices.

Co-developed-by: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
Signed-off-by: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
Signed-off-by: Yingchao Deng <yingchao.deng@oss.qualcomm.com>
---
 .../hwtracing/coresight/coresight-cti-core.c  | 62 ++++++++++++++---
 drivers/hwtracing/coresight/coresight-cti.h   | 69 +++++++++++++++++++
 2 files changed, 123 insertions(+), 8 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-cti-core.c b/drivers/hwtracing/coresight/coresight-cti-core.c
index d0e5545aad7f..69d52db21995 100644
--- a/drivers/hwtracing/coresight/coresight-cti-core.c
+++ b/drivers/hwtracing/coresight/coresight-cti-core.c
@@ -73,6 +73,35 @@ void cti_write_all_hw_regs(struct cti_drvdata *drvdata)
 	CS_LOCK(drvdata->base);
 }
 
+/*
+ * Qualcomm CTIs do not implement the CoreSight Claim tag protocol, so
+ * bypass coresight_clear_self_claim_tag() for them.
+ */
+static void cti_clear_self_claim_tag(struct cti_drvdata *drvdata,
+				     struct csdev_access *csa)
+{
+	if (drvdata->is_qcom_cti)
+		return;
+
+	coresight_clear_self_claim_tag(csa);
+}
+
+static int cti_claim_device(struct cti_drvdata *drvdata)
+{
+	if (drvdata->is_qcom_cti)
+		return 0;
+
+	return coresight_claim_device(drvdata->csdev);
+}
+
+static void cti_unclaim_device_unlocked(struct cti_drvdata *drvdata)
+{
+	if (drvdata->is_qcom_cti)
+		return;
+
+	coresight_disclaim_device_unlocked(drvdata->csdev);
+}
+
 /* write regs to hardware and enable */
 static int cti_enable_hw(struct cti_drvdata *drvdata)
 {
@@ -86,7 +115,7 @@ static int cti_enable_hw(struct cti_drvdata *drvdata)
 		goto cti_state_unchanged;
 
 	/* claim the device */
-	rc = coresight_claim_device(drvdata->csdev);
+	rc = cti_claim_device(drvdata);
 	if (rc)
 		return rc;
 
@@ -101,7 +130,6 @@ static int cti_enable_hw(struct cti_drvdata *drvdata)
 static int cti_disable_hw(struct cti_drvdata *drvdata)
 {
 	struct cti_config *config = &drvdata->config;
-	struct coresight_device *csdev = drvdata->csdev;
 
 	guard(raw_spinlock_irqsave)(&drvdata->spinlock);
 
@@ -118,7 +146,7 @@ static int cti_disable_hw(struct cti_drvdata *drvdata)
 	/* disable CTI */
 	writel_relaxed(0, drvdata->base + CTICONTROL);
 
-	coresight_disclaim_device_unlocked(csdev);
+	cti_unclaim_device_unlocked(drvdata);
 	CS_LOCK(drvdata->base);
 	return 0;
 }
@@ -144,24 +172,36 @@ void cti_write_intack(struct device *dev, u32 ackval)
 /* DEVID[19:16] - number of CTM channels */
 #define CTI_DEVID_CTMCHANNELS(devid_val) ((int) BMVAL(devid_val, 16, 19))
 
+/* DEVARCH[31:21] - ARCHITECT */
+#define CTI_DEVARCH_ARCHITECT(devarch_val) ((int)BMVAL(devarch_val, 21, 31))
+
 static int cti_set_default_config(struct device *dev,
 				  struct cti_drvdata *drvdata)
 {
 	struct cti_config *config = &drvdata->config;
 	u32 devid;
+	int nr_trig_limit;
 
 	devid = readl_relaxed(drvdata->base + CORESIGHT_DEVID);
 	config->nr_trig_max = CTI_DEVID_MAXTRIGS(devid);
 
+	/*
+	 * QCOM extended CTIs implement more triggers than the architectural
+	 * limit - standard ARM CTIs keep the 32 trigger maximum so that no
+	 * unused trigger state is allocated for them.
+	 */
+	nr_trig_limit = drvdata->is_qcom_cti ? QCOM_CTIINOUTEN_MAX :
+					       CTIINOUTEN_MAX;
+
 	/*
 	 * no current hardware should exceed this, but protect the driver
 	 * in case of fault / out of spec hw
 	 */
-	if (config->nr_trig_max > CTIINOUTEN_MAX) {
+	if (config->nr_trig_max > nr_trig_limit) {
 		dev_warn_once(dev,
 			"Limiting HW MaxTrig value(%d) to driver max(%d)\n",
-			config->nr_trig_max, CTIINOUTEN_MAX);
-		config->nr_trig_max = CTIINOUTEN_MAX;
+			config->nr_trig_max, nr_trig_limit);
+		config->nr_trig_max = nr_trig_limit;
 	}
 
 	config->trig_in_use = devm_bitmap_zalloc(dev, config->nr_trig_max,
@@ -684,6 +724,7 @@ static int cti_probe(struct amba_device *adev, const struct amba_id *id)
 	struct coresight_desc cti_desc = { 0 };
 	struct coresight_platform_data *pdata = NULL;
 	struct resource *res = &adev->res;
+	u32 devarch;
 
 	/* driver data*/
 	drvdata = devm_kzalloc_obj(dev, *drvdata);
@@ -708,6 +749,10 @@ static int cti_probe(struct amba_device *adev, const struct amba_id *id)
 
 	raw_spin_lock_init(&drvdata->spinlock);
 
+	devarch = readl_relaxed(drvdata->base + CORESIGHT_DEVARCH);
+	if (CTI_DEVARCH_ARCHITECT(devarch) == QCOM_ARCHITECT)
+		drvdata->is_qcom_cti = true;
+
 	/* initialise CTI driver config values */
 	ret = cti_set_default_config(dev, drvdata);
 	if (ret)
@@ -753,7 +798,7 @@ static int cti_probe(struct amba_device *adev, const struct amba_id *id)
 	cti_desc.groups = drvdata->ctidev.con_groups;
 	cti_desc.dev = dev;
 
-	coresight_clear_self_claim_tag(&cti_desc.access);
+	cti_clear_self_claim_tag(drvdata, &cti_desc.access);
 	drvdata->csdev = coresight_register(&cti_desc);
 	if (IS_ERR(drvdata->csdev))
 		return PTR_ERR(drvdata->csdev);
@@ -767,7 +812,8 @@ static int cti_probe(struct amba_device *adev, const struct amba_id *id)
 
 	/* all done - dec pm refcount */
 	pm_runtime_put(&adev->dev);
-	dev_info(&drvdata->csdev->dev, "CTI initialized\n");
+	dev_info(&drvdata->csdev->dev,
+		 "%sCTI initialized\n", drvdata->is_qcom_cti ? "QCOM " : "");
 	return 0;
 }
 
diff --git a/drivers/hwtracing/coresight/coresight-cti.h b/drivers/hwtracing/coresight/coresight-cti.h
index 634bdce5cdfd..889ba44ea65f 100644
--- a/drivers/hwtracing/coresight/coresight-cti.h
+++ b/drivers/hwtracing/coresight/coresight-cti.h
@@ -59,6 +59,39 @@ struct fwnode_handle;
  */
 #define CTIINOUTEN_MAX		32
 
+/* QCOM CTI extension */
+#define QCOM_ARCHITECT		0x477
+
+/*
+ * QCOM extended CTI supports up to 128 trigger signals per direction.
+ * Only applied to devices identified as QCOM CTIs, so that standard
+ * ARM CTIs keep the architectural 32 trigger limit and do not allocate
+ * unused trigger state / register banks.
+ */
+#define QCOM_CTIINOUTEN_MAX	128
+
+#define QCOM_CTIINTACK		0x020
+#define QCOM_CTIAPPSET		0x004
+#define QCOM_CTIAPPCLEAR	0x008
+#define QCOM_CTIAPPPULSE	0x00C
+#define QCOM_CTIINEN		0x400
+#define QCOM_CTIOUTEN		0x800
+#define QCOM_CTITRIGINSTATUS	0x040
+#define QCOM_CTITRIGOUTSTATUS	0x060
+#define QCOM_CTICHINSTATUS	0x080
+#define QCOM_CTICHOUTSTATUS	0x084
+#define QCOM_CTIGATE		0x088
+#define QCOM_ASICCTL		0x08C
+/* Integration test registers */
+#define QCOM_ITCHINACK		0xE70
+#define QCOM_ITTRIGINACK	0xE80
+#define QCOM_ITCHOUT		0xE74
+#define QCOM_ITTRIGOUT		0xEA0
+#define QCOM_ITCHOUTACK		0xE78
+#define QCOM_ITTRIGOUTACK	0xEC0
+#define QCOM_ITCHIN		0xE7C
+#define QCOM_ITTRIGIN		0xEE0
+
 /**
  * Group of related trigger signals
  *
@@ -168,6 +201,9 @@ struct cti_config {
  * @spinlock:	Control data access to one at a time.
  * @config:	Configuration data for this CTI device.
  * @node:	List entry of this device in the list of CTI devices.
+ * @is_qcom_cti: True if this CTI is a Qualcomm vendor-specific
+ *		 variant that requires register offset translation
+ *		 via cti_qcom_reg_off().
  */
 struct cti_drvdata {
 	void __iomem *base;
@@ -176,6 +212,7 @@ struct cti_drvdata {
 	raw_spinlock_t spinlock;
 	struct cti_config config;
 	struct list_head node;
+	bool is_qcom_cti;
 };
 
 /*
@@ -229,9 +266,41 @@ struct coresight_platform_data *
 coresight_cti_get_platform_data(struct device *dev);
 const char *cti_plat_get_node_name(struct fwnode_handle *fwnode);
 
+static inline u32 cti_qcom_reg_off(u32 offset)
+{
+	switch (offset) {
+	case CTIINTACK:		return QCOM_CTIINTACK;
+	case CTIAPPSET:		return QCOM_CTIAPPSET;
+	case CTIAPPCLEAR:	return QCOM_CTIAPPCLEAR;
+	case CTIAPPPULSE:	return QCOM_CTIAPPPULSE;
+	case CTIINEN:		return QCOM_CTIINEN;
+	case CTIOUTEN:		return QCOM_CTIOUTEN;
+	case CTITRIGINSTATUS:	return QCOM_CTITRIGINSTATUS;
+	case CTITRIGOUTSTATUS:	return QCOM_CTITRIGOUTSTATUS;
+	case CTICHINSTATUS:	return QCOM_CTICHINSTATUS;
+	case CTICHOUTSTATUS:	return QCOM_CTICHOUTSTATUS;
+	case CTIGATE:		return QCOM_CTIGATE;
+	case ASICCTL:		return QCOM_ASICCTL;
+	case ITCHINACK:		return QCOM_ITCHINACK;
+	case ITTRIGINACK:	return QCOM_ITTRIGINACK;
+	case ITCHOUT:		return QCOM_ITCHOUT;
+	case ITTRIGOUT:		return QCOM_ITTRIGOUT;
+	case ITCHOUTACK:	return QCOM_ITCHOUTACK;
+	case ITTRIGOUTACK:	return QCOM_ITTRIGOUTACK;
+	case ITCHIN:		return QCOM_ITCHIN;
+	case ITTRIGIN:		return QCOM_ITTRIGIN;
+
+	default:
+		return offset;
+	}
+}
+
 static inline void __iomem *__reg_addr(struct cti_drvdata *drvdata,
 				       u32 off, u32 index)
 {
+	if (unlikely(drvdata->is_qcom_cti))
+		off = cti_qcom_reg_off(off);
+
 	return drvdata->base + off + index * sizeof(u32);
 }
 
-- 
2.43.0


