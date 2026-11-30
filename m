Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557B9606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D8eYuSyx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXphdW/L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EFfEbyTW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bbF1dcR/rbO7rSfp3RKkcqZf2zvVcI+63A34I7DYYsE=; b=D8eYuSyxByuEaV
	qAwDXWok5Ivsi1Iq8en7HDzo97BAfCGSXVJqi80HVOozzQ1g/Yifw/MwKkurKKzNzHVZsjEXzYJFy
	uqQM4eUwN+FDz0EVuCMEvnne/AOREgdOzXE/R/vH0ut0K/2K7BS5JE+DfyrcS8+ypinSV/YY9gTMp
	xga1n6CCIQQhDxx1agVXDB09GTjTgZJh3YBsjFYHvP9esHQfmfy0pyhhM0hfgORINWr2Osg5NmyUi
	3ClnMpiDYMacFYa5Nb/yzMhEqcoTEoBY1aWx7ELWPa5YAYwxb6M78T+PHEb0f/odOHTpUTC4DSYXU
	KD+jegT2OKgNYT6chgCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvZt-00000003Wwh-3fXW;
	Mon, 30 Nov 2026 07:13:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvYo-00000003WhJ-3Ogl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:12:28 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUfE008263
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bbF1dcR/rbO7rSfp3RKkcqZf2zvVcI+63A34I7DYYsE=; b=UXphdW/LHgPgkYn5
	7dzBzGunVkmqE9GQewbdzqnQdMVEVG3Z15vuk4ULoDhK2ej9CQ457i0ZRkjb5Lmu
	GDXo480eG3/wRohsZVFQGaohf+CtME2jQ1bAPU2ZlcidpFQWX2pAYf53gMxn7kPw
	Zwbum2HPZ5I1pYss1zmYnlt6gZYnDNju4GkcDPZ83mL0WywgaXaUdwA8zJf3Dyqt
	7Gc1Ps4D69NXWJbcU29Yv8X6NQIviGbY5GA1KsDIwLr67Af3GOrnqT7mL1NahfBS
	XIgplzfxGT7/vQopCtxaLf6i3OMY/uzixoFI5UQuxAyLwVO4ayXcVDb3ulIPt5qH
	v+CyIA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jd06s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:26 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b647bbf8a9so8972391b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022746; x=1796627546; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bbF1dcR/rbO7rSfp3RKkcqZf2zvVcI+63A34I7DYYsE=;
        b=EFfEbyTWzd53XVuLO60ZQ5Fe4Lotn2JViEwSa2RL5foRRA33Plo65EftiF/dk1AIRX
         Yd2C+e2VGesWwZsDUhAyqz50q+0Hrw0V0ziKuRvKoAwbVvG/biKEEQlc7WAUgGQ0aZ+P
         fk+CSqy3fATYXIbGz0i5eupeh09SpgYn9dbm6YTLMhjW5t5Vbl05xLBSmv4/GVsWMovW
         w7bSfRy0ic1+MXzVH+BfX/AAi42pnCBqQz+DyCWhZeXa/vdCCt8Wh7T4ugZqbNpeSsRi
         Ygj4k30o7hwKdui8OYRj0A+EPI9oP1nYk37MSsI453Ds475RghHfcvm8yFJ73emyDp8a
         //Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022746; x=1796627546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bbF1dcR/rbO7rSfp3RKkcqZf2zvVcI+63A34I7DYYsE=;
        b=MnMHlXHi8QZe1TiKSwYaEYgynD53WIM4SFRx3jnu20QsCgTVs9yA8wRzvD2bDrPoO8
         vRNIhK9wJpJxP4drH2LE3xzcvkSbfq9RdzMBi9eUojCASYoBwquzQNbrj/ASz3e4z64w
         76YDkNiavbZYP6ErO4b5vXNB6erN/J7HUR/UmoXWcbC226pPeNsKlonXWxwCnYxqk9Bi
         HxNXpz/1vlx7ZBr2uXBF27juAJZPfuUR3h8KYwXiOUfwE+Ghgye4PihOplb62SsRgJ4x
         NBWnzu08RfUdYwpS3FS/NKJAWm25Xg+Y3EIamvneuJEJwTDKvMhjBp5srf4sNtl5vzC6
         aUbw==
X-Forwarded-Encrypted: i=1; AL+hErFuF+tunu4WXHpxufExywu3B3zVHhWjZjTkKrCfzp94NRFi5vwmytQpWxXLlWjHjmDGNaVS6Qo5S0mVg/nhcc4Y@lists.infradead.org
X-Gm-Message-State: APuU4Z95nbt2CgauiK+wX7W5pZ98AZrIri0qcocP6shRq5vdfc+5LTxE
	fVfvyY6eSJGd6iy4z1eCTTDUa+H14qinublELzdZltqyaWwsmm9HYfpuurks1tLKQFs8IsRW90y
	FZ9xWtfyE6uvwWJh4hs2wf0wT0Z4ZCB7d8/9wvxHaKgYPz424Zh2GAHj1EsJyKFJP7M03EJj4iO
	Kxgw==
X-Gm-Gg: AZFdTZfUpOIu8Y0Y3Rz+HTPV6hAPHCBaw+3TE9XNmY4DH9DauO5d/iKeuOW0QlO8GM/
	6cypD4JiRXkTV++N7rGGxXKLOEgCi8wv1uVDogz6qxHhjDQQ+gRBcV1+ae8ilcY68ueMCP7LnZP
	oOIRpIEx0d4+kMtxkNmdID4RSxsCyF+Az6H6Iu44kEMQ1h4svTG0uNPHQTkobR/eFSvzTR7Ve4g
	zKGSMF/5ws699etBOY4zsIouT82EvCvrfHlTWom3F0E1s0Px10ykwzktczE42LOWeblad7xPEit
	30HIBvgjIV/ZRz4naa8AWs+WVXNYCmt1+/0AJQOMtn1kQPGAO+qoRoW0QgQqYx7A7Q0p0/06wjp
	Yg40fW9+jXPwsAdFlT5/zC5pRB6v9TFM2SpjThnIAMHtsrBZhC1DOenqXg256tAAYdq+BSp5hMe
	ZhgB+iRxzg5mEuo9EnW/8CXZ05Gx4LzoimqBE=
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id d2e1a72fcca58-8c87c8602cemr31415039b3a.42.1796022745599;
        Sun, 29 Nov 2026 23:12:25 -0800 (PST)
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id d2e1a72fcca58-8c87c8602cemr31415003b3a.42.1796022745069;
        Sun, 29 Nov 2026 23:12:25 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:24 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:30 +0800
Subject: [PATCH v2 2/8] coresight: tmc: split ETR buffer sync from hardware
 state readback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-2-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022725; l=5302;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=gRoZQLdGrEPdQWPfGGZ2dU5uB7hEiy52AUV21C/YpNk=;
 b=pWFBQskRJ2Z4dShdQA1LKbuT6C4m4kNWW7QdKcI/ZXDEFXGJQd9/OiCQKOt62kmHB8yEQU93e
 r7Itterdb2JAhZzSpsKzl+ApsFBA+RmVJq0VOE9HQswcAl9Z1X7Zscq
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: LXxq-oq22rtjKL5Xb9h2Elcygslk5Ixw
X-Proofpoint-GUID: LXxq-oq22rtjKL5Xb9h2Elcygslk5Ixw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX40Oi0wW1WRox
 bWHFNY7E99iaaY9V2Y3glpmwoA+S11QMUgJEPwUqAHgt4NMb085nX1YvNFjs/g89LxnpOCB/WKp
 T4Eh2rXJLiZGa5TRqDl2HZrmAEXEM3UcDPxTptJWN+bVN8ea/kv/CWf92CF2/Vzg9IbnNNX0Yav
 jiEUscYRrT8lwENQwLJj8RSABe3K9wevrtjwlabj0cBA1xk4hvQfMuDTNxGZN8ejodluSxJSMfy
 NIrkvOxyJPmbrxpY8H7JyMD6bEZn+N4buGc9x0RtRIEIKmJRM/N0c5bYw14dtig7HWkQVS1mx6T
 mjcZCiS85M77dOUf8IC148dp2S/bIBYbyrEa4oU/UTKeriGsn25IuDjY1LKB5DNCRttYLzPj17E
 /5e83oQiSgjI/S4g38O0P0YEQ83oJe2stDKBRxbRZ/hwKuRl+aQu336Tbk2pctyeT/SXT/rSsiH
 ujDYM4NAkzPDgApozqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX6PQekBscN/T9
 vWfFmv1s6kjSX2cFAfPHRRiIxWdtSWK+funchG+li195nygMWDPWr4SFuKvoCEu5Oz6GJsOJXPr
 PyIkHMi3WplQVRT49VZpj2YwDjPz8Ys=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d21da cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Bdb5H6vzMyk8F2SUJDQA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_231226_870738_7AA96AF0 
X-CRM114-Status: GOOD (  22.90  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tmc_sync_etr_buf() reads RRP, RWP and STS from the TMC registers and
uses them to update the ETR buffer offset, length and full flag. The
register reads and the buffer update are independent steps.

Add struct tmc_etr_hw_state for the RRP/RWP/STS triple and split the
sync into tmc_etr_read_hw_state(), which reads the registers, and
tmc_etr_sync_buf_from_state(), which updates the buffer from a given
state. Do the same for the sysfs buffer sync. tmc_sync_etr_buf() and
tmc_etr_sync_sysfs_buf() keep their behaviour by reading the registers
and calling the new helpers.

This allows an ETR whose RRP/RWP/STS are obtained by other means to
reuse the buffer sync logic.

No functional change intended.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 52 ++++++++++++++++++-------
 drivers/hwtracing/coresight/coresight-tmc.h     | 12 ++++++
 2 files changed, 51 insertions(+), 13 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..3f1b4f5b011c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1019,27 +1019,31 @@ tmc_etr_buf_insert_barrier_packet(struct etr_buf *etr_buf, u64 offset)
 	return offset + CORESIGHT_BARRIER_PKT_SIZE;
 }
 
+static void tmc_etr_read_hw_state(struct tmc_drvdata *drvdata,
+				  struct tmc_etr_hw_state *state)
+{
+	state->rrp = tmc_read_rrp(drvdata);
+	state->rwp = tmc_read_rwp(drvdata);
+	state->sts = readl_relaxed(drvdata->base + TMC_STS);
+}
+
 /*
- * tmc_sync_etr_buf: Sync the trace buffer availability with drvdata.
+ * tmc_etr_sync_buf_from_state: Sync the trace buffer availability with
+ * the ETR hardware state in @state.
  * Makes sure the trace data is synced to the memory for consumption.
  * @etr_buf->offset will hold the offset to the beginning of the trace data
  * within the buffer, with @etr_buf->len bytes to consume.
  */
-static void tmc_sync_etr_buf(struct tmc_drvdata *drvdata)
+static void tmc_etr_sync_buf_from_state(struct tmc_drvdata *drvdata,
+					const struct tmc_etr_hw_state *state)
 {
 	struct etr_buf *etr_buf = drvdata->etr_buf;
-	u64 rrp, rwp;
-	u32 status;
-
-	rrp = tmc_read_rrp(drvdata);
-	rwp = tmc_read_rwp(drvdata);
-	status = readl_relaxed(drvdata->base + TMC_STS);
 
 	/*
 	 * If there were memory errors in the session, truncate the
 	 * buffer.
 	 */
-	if (WARN_ON_ONCE(status & TMC_STS_MEMERR)) {
+	if (WARN_ON_ONCE(state->sts & TMC_STS_MEMERR)) {
 		dev_dbg(&drvdata->csdev->dev,
 			"tmc memory error detected, truncating buffer\n");
 		etr_buf->len = 0;
@@ -1047,11 +1051,23 @@ static void tmc_sync_etr_buf(struct tmc_drvdata *drvdata)
 		return;
 	}
 
-	etr_buf->full = !!(status & TMC_STS_FULL);
+	etr_buf->full = !!(state->sts & TMC_STS_FULL);
 
 	WARN_ON(!etr_buf->ops || !etr_buf->ops->sync);
 
-	etr_buf->ops->sync(etr_buf, rrp, rwp);
+	etr_buf->ops->sync(etr_buf, state->rrp, state->rwp);
+}
+
+/*
+ * tmc_sync_etr_buf: Sync the trace buffer availability with drvdata,
+ * reading the ETR hardware state from the TMC registers.
+ */
+static void tmc_sync_etr_buf(struct tmc_drvdata *drvdata)
+{
+	struct tmc_etr_hw_state state;
+
+	tmc_etr_read_hw_state(drvdata, &state);
+	tmc_etr_sync_buf_from_state(drvdata, &state);
 }
 
 static int __tmc_etr_enable_hw(struct tmc_drvdata *drvdata)
@@ -1187,7 +1203,9 @@ tmc_etr_free_sysfs_buf(struct etr_buf *buf)
 		tmc_free_etr_buf(buf);
 }
 
-static void tmc_etr_sync_sysfs_buf(struct tmc_drvdata *drvdata)
+static void
+tmc_etr_sync_sysfs_buf_from_state(struct tmc_drvdata *drvdata,
+				  const struct tmc_etr_hw_state *state)
 {
 	struct etr_buf *etr_buf = drvdata->etr_buf;
 
@@ -1195,7 +1213,7 @@ static void tmc_etr_sync_sysfs_buf(struct tmc_drvdata *drvdata)
 		tmc_etr_free_sysfs_buf(drvdata->sysfs_buf);
 		drvdata->sysfs_buf = NULL;
 	} else {
-		tmc_sync_etr_buf(drvdata);
+		tmc_etr_sync_buf_from_state(drvdata, state);
 		/*
 		 * Insert barrier packets at the beginning, if there was
 		 * an overflow.
@@ -1206,6 +1224,14 @@ static void tmc_etr_sync_sysfs_buf(struct tmc_drvdata *drvdata)
 	}
 }
 
+static void tmc_etr_sync_sysfs_buf(struct tmc_drvdata *drvdata)
+{
+	struct tmc_etr_hw_state state;
+
+	tmc_etr_read_hw_state(drvdata, &state);
+	tmc_etr_sync_sysfs_buf_from_state(drvdata, &state);
+}
+
 static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 {
 	CS_UNLOCK(drvdata->base);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 319a354ede9f..c3eec5e75fd0 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -167,6 +167,18 @@ enum etr_mode {
 
 struct etr_buf_operations;
 
+/**
+ * struct tmc_etr_hw_state - ETR hardware state needed to sync a trace buffer
+ * @rrp	: RAM read pointer.
+ * @rwp	: RAM write pointer.
+ * @sts	: TMC status.
+ */
+struct tmc_etr_hw_state {
+	u64	rrp;
+	u64	rwp;
+	u32	sts;
+};
+
 /**
  * struct etr_buf - Details of the buffer used by ETR
  * refcount	; Number of sources currently using this etr_buf.

-- 
2.34.1


