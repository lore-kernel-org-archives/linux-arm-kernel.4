Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9FF606A332
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=odX/slYT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bEY/BiTz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g1F+inUe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=; b=odX/slYT3cqdts
	hlmyyh0jjdbyOx+R0DnLD+ouqPXYsnHh9pauh+8v8VMQHi82tAtVfF7cmTagX+uUPZ9DbL8lQ6bWK
	633f1m4qp0NA9H8TpCPZmu1G5BZCQFYxAY6xt/T6xiw4cUoMPK1QwHO3IGJwtLooDOXrh+vE4FcSK
	7dkweiiFOIa/rIA5FWwSLjpdZeQplXpfK0RfRotCzj19BgcxYVkLnNOTDwwnVpuQmUhddXSCHN0FQ
	JwWZtgGKLJPdIbifEWIOrHZM5sIbB/6Vw28WG8ylvUeLCJle6Qk7xUhR8/0BWQkf4kOX/NlwTCUGd
	MjKTGLfHoZMNWZevUY5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQZ-0000000CSCA-1lKz;
	Wed, 16 Dec 2026 05:19:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQU-0000000CSA6-3dMA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:19:43 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b3vR977897
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:19:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=; b=bEY/BiTzayp701N9
	3eacS62zJ69GVx5wOyg8McQ+9EMFNi2pH1/3EfIRX+TBt+c8zmq3QdE8i2hlVwYA
	TGMtzaAC6wjuWNLU+JfLgRjqQu9Oi8HAIEsx3SYNbawNcH1cPLnWcFCSVno5JIj3
	ZOejg94d26GsQ/wCSaAKTQAYEgoz7ZUWssDWcHiTzjyT6CjF+hMmnKFULw1THeCA
	rfRNN49QRC5wcolpjXQgDR7SWzfOe8Ulnuc41y1HnC8Onf/gSyvSkinPUbjLmjDN
	s5nnb+XIPBfnVrq9r/p7M5t5sYFC0+pZyCOCAl4FtYuGizMn0+d5dvQbWJfH4DYR
	u3Ne4w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn51vg0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:19:42 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1500030a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398382; x=1798003182; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=;
        b=g1F+inUeR2s1NFPh3ThgFACNckC01ww0q3OH3XUv89V60MP4+Eyhrx1VUiVAG0tkVP
         OKPEEyhfHR2rjSLKScOzgujjCda6RMuMHNPzJnvE6Oo8aYNkf31qxKaJv2eAToDXQ421
         xHYxp6veyzOo+/UkkSHcRFgopZJrvpSZN5eNNJFp25dcVTecLSOb8kBX7bYz78hrVxjs
         IQUm+gB3D823K1HQ6wV1O83/DOHqhf0F7bfTs/51nyCekrjjrM5OkYIFRS1Dom7LWOT6
         EtkQJAFcFy5Lxrix6kGrwN5jHqOrCW1gVJKi41iSVY98J/cnwexdGNm9aL/MRTXJhQmr
         YmdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398382; x=1798003182;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=;
        b=A7Y8uw0+Cw99dww+0bTf9Er/etUMggG4kQgbXiw4arIiQPiu+KRnm59e1RI4E5BUCq
         +WPiUDVJYij5b3y4+h5U/i0lbC40FNh9Marr9kmaMaMxsgdku79D58Keihp9MfsMIk+8
         R8BNh34fEY+zRDjesemfVCfi6RLuzKZXxHWZxyBNEIxJZr1d79EMv8qve7pRDIqDL2E+
         QWYLfBAqyPK5rd8K6RYTvKiqdTU4GoFpf/jn8WR7lKHfCQ8DBzQp5fkp/bwxdlTBpQAz
         5BDLBZQitiydGPo2d21DN6K79WrZQvEuJGFD1MtwcCll7BohSMUoP/MDTWwZvyPo39rp
         Cp0Q==
X-Forwarded-Encrypted: i=1; AL+hErHOld4UPy8lo4iIcMw4q9soRGx9WiAenqgzj/YLZpx3VYQZ4YDVXxLUs0V1XjxMu7HIAMFVvurIdzR64t1jWi/M@lists.infradead.org
X-Gm-Message-State: AB4q+uGNcl1FlwL4VXkEvsnbLRst6fGaKU4WunG/iud+2mvOqKmbLMks
	l576yktHmwy0NVkVCC8nZJzWdAP51BXzXiNnLD+6kGeVbFrWOgA4zy47g6tCQo7Vhz+7x0wr6Uo
	79RTATTucLKivGp3xIZDxr7HbELgthgVfQ2AdoiRUpsswMg2zBbpZ9vXDzppeLZ/iv7EmPUl/lZ
	RDRcrGEx0XzjMf
X-Gm-Gg: AZFdTZfhn603QF2aTXxCytbzlFW8WDB4uoORCWfd3wJ7t3pekLNaGjbPNmp9mh4skGy
	ivawScnirsmPdFb56ZHucNpojtaJBp95TaLP5zNn+2We5L8aeLtj6zxE/RlaJp55OPdeZQn2CaG
	8Dy+XXRDN47kpBur4IqCBq3FKVF97UhnrnAwy7tlpzGOi2IV6WFLB6nQu14pOu4n7nzSHpDV0Xm
	QA4Gp8CzNrM2YXpOgTqXP4cSKXwJ8ngcssD/vjIrCq3jyXHzTN2xVvhVYR2c0K6NIJx5r91RAeP
	l37iwO+jmLDb0Ns05j9oTvmugw40iW3QAimAmj1Sj4v/3euKLrssYZ6Ukk51Yf3FhXWVIZ29p6X
	LNxTuF0SkPPEu5AgVtFvUgjW3OEPVtwARhMrdxkFate0Vocr2/iN/qqX3nO/78QFO8qaIcNwbaL
	QfVQzg8J7HVyvB9SAUjcLUnnDdn0XWVL0bCu96RzRpJ0OfmHqYow==
X-Received: by 2002:a17:90b:35cb:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b94c93d204mr868317a91.34.1797398381462;
        Tue, 15 Dec 2026 21:19:41 -0800 (PST)
X-Received: by 2002:a17:90b:35cb:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b94c93d204mr868286a91.34.1797398380720;
        Tue, 15 Dec 2026 21:19:40 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:40 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:53 +0800
Subject: [PATCH v26 3/8] coresight: tmc: add a function to switch the ETR
 to a free etr_buf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-3-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=4845;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=4E1HPuN0FAeCqrEUgd/hm8YjB4MUWwXIGavJTJwSDN8=;
 b=tCV2AbAcdd5IkA7znIs6ENYv4NswJLuK/k0UAcoYF84LfbNE7uSTbWsHWNZ4S5Ns0PhfhXOtg
 M9AB3vDtGwkCmrNOWY15VAADiY9p/EX1zli86zDJCkOi/N8iVfk+4wc
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: lA2IkFi2zpl9x8LBgrihZrIz8ImgZTcz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX+5ysd0D9RRZY
 jEbVzi8Hkex4aqGEcUVkMD77ytIHtsaazcuRz9SUcDKIYKiL+sm/qyJmkzdXq3rSV3sp7q+s3fr
 GJpfY9gEcBFVl3pRk8ulj9pkd2kR8IA=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b221f6e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=z-iXM9TJyjA7tvrExkUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXxFYRK7rjn8ZS
 XC0Me75/DowcZhkav0qzs4WG0GZHJ/cmQeFf/bYyW96/2dXnKLv6/44PCCFem1P8oZe6l3mKXvZ
 YmUp2JfvoA9XfqN62pnK4eQld4xZtJhonWiWLk1Tc3TM6MYj4j4dcGr5qHxq8uUy6e+uVKpuGa2
 huGF7aozUViSqDx8/hO1EHXgk/KM7NLVPce1bUzfyObJ91NSdMr8UTMYglnt65sJ4jwHYTee6la
 1YoWR0uJuXV1h4JPjHqG+6iSutFeglxrbeZmhyCC6WYU5Ep1iFVlBL57E3NKmupGgkRR6VquohV
 QJqifOhAJapShRs+Owp1XU4V7xLYBDOECOvPlgG/PxC5KQCXitTMQrGzxXuMNqXCRe8wZg2ZMAh
 88fgYuhE9MVHDOrZjh002D8qNlNOhZsaop3wycHsWDCI1p1CsMWa4X7v38RdhGX1qU2cVDDVkSG
 f+fz4w4QQOEL27xz64g==
X-Proofpoint-ORIG-GUID: lA2IkFi2zpl9x8LBgrihZrIz8ImgZTcz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_211942_918814_CE88A3AF 
X-CRM114-Status: GOOD (  28.61  )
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
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 70 +++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 74 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index c32cec14477d..d9073d3890a2 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,76 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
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
+ * sysfs mode or has been shut down, there is no free buffer, or the ETR fails
+ * to restart. The ETR is left untouched in the first two cases. If the ETR
+ * fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	/*
+	 * tmc_shutdown() stops the ETR and resets drvdata->etr_buf with the mode
+	 * left as sysfs, don't sync or restart it then.
+	 */
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS ||
+	    drvdata->etr_buf != drvdata->sysfs_buf)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	if (!curr_node || !picked_node) {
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


