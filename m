Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44D3606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3P/BiuAE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MK0p2zZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b1z2OF/a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=3P/BiuAEQQhx3E
	nNoxF7jEP3W/SeBxE7qObAK/AE9H6pU+6Sk1g9bxe0uOJbGURuvo8t6gBamDHM5NzG3KunHHRhef7
	pdlGYseAcQbW3TgqBYwjVb1z8WaBWbfSXA4BzahP12uN5CTo/F0XC2qekggy9HIb0Ml8xp/36T/7T
	26Kc3ANMeQbJ2WWScaXmDthhvzVD74u3IVO2BYk0PWeaxLl+f99Q4UfYS1wTTHFS3YkrRr6dDc4Kp
	tKGxsMxz2OFtHBVkZx47F1dKX14aUzyLkLKOWSjDqH4CleDYaGUWP9ewHBJF5nUPq9HMbI2nId+cY
	3XYnNwC1W0lROPgC95lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEIi-0000000BSE1-22Hb;
	Wed, 09 Dec 2026 09:49:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEIF-0000000BS7K-48BP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:49:26 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aRw31111139
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 09:48:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=MK0p2zZqMh5kYnwM
	yEyAAdJQXrMNFOxNlPoWLvomivjMVXoO5dwoumG/TwzH97/EJyez9Im3T8I1Cw2z
	Nj1/YlE3VtjIomFz2VuKilJK8wDdTN5Euq/mWp79LcuqHZohVrn7E17YVZvoGu6/
	lpJ4dFswZgfdShIU0LnBohNbKeOtWDABErF63Jj3JGQDpsOLsQ+9nhq2QZEyVb9v
	l+sx7c4SPVvuzsAIQUPwf2G42xzAUqUMhAOyAuU28mHbPImfwW7gFT3wDLlETxfJ
	dulweTPeQIl2L/IHkM7bpl6oMNeSi4kYzsqiSCfldg6HA56cvdj+p3FxorGKXXJJ
	xFXF0Q==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1axt6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:48:58 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990ca9607c3so315692241.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809738; x=1797414538; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=b1z2OF/a35gAWH3GWopbjXoiBmk622Gt70bje1mHh0k+OJqIgRbBJss78l5QEAgzlq
         /LRHqX27/odPNF0Tp3IzODQV9MJo9x4Fw1ifr1uq2sTi5smbg0qJojllgh/KeUQk5Y6o
         nJMSBWnua+78H0+6aG0ozTDQ+pt2PuJNYmDOuXgZF9ox9Vtsl7HDIQMcQ7ateRjV6sDe
         wa0u5Md4z8c6ajpLBqmHJGse9xFNHrWV8WVqKc/7v3dwDRO3CA6f6lCg1WvNstM6IsfI
         go/q/f9i7jsfCNP5za3CItQr6iM0U68uCUUl6JQk8DkGMi1UEx8yUp23Pb8yc9hEiTiL
         WMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809738; x=1797414538;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=M3j1IUC8WEY8vjuepmrf+t4Z+gyKn13tir1Bkpz1MDx0v7DU7D46y+qvgQP8YimhVC
         Cct9RpUwsegr5yAP5tI3K9vv/0UuhXNFLW63OkHkM5ZIPMn7p+yeHNjKlpmFZbebwLwf
         c9zqIXLR3E1m+COF/VONHSt+KiBnN/a10LxevReuZEmb8P7agsNRBiCOUiUSOgNuEh5B
         fuTAKLac9rjJQT1uejUjJWndPt/YaN4auth9/OojC6gsAjLxGmw2G49f9jTSNNOQSvyT
         JjeJgPZjgw97+VxzGP1xRI7hI62t8i4KvSxxnYxvmh8yjUyYXb8DVmuOFNZZhHMM3P4y
         F2aQ==
X-Forwarded-Encrypted: i=1; AL+hErGFHfVl2kvWqPhmke/DzJiDAJ2SE1/GKjucQXOpquit9sVdS8ndyxw5JH9WScdXho/sNWJHNcT4Xk4gPZ/tjnGP@lists.infradead.org
X-Gm-Message-State: AB4q+uG+Cf9CFQD2t6VPk8hR6my5/wgqPndgF60INr4F79p7JDobtuws
	tvNwHlZ7w7ja8VXZchmlI6qVQTNQylMAyL7ipYG9Oz3gH44Adf/Cv6b8LqR+/aK8MXFnO/YNw6d
	20qAsWSvP4hJ2mj/GgWxEbfSV9pFAEkt5Vx1P8C6XBWwuXF0FrigLzs0lyb4SRTBU5Y+snQoHUk
	hKBQ==
X-Gm-Gg: AZFdTZfgnj4FP6n8lKIjCFB8h+xentkdWWg2xBgLQqOuGb/+2dXzS79TZudWwRuoR6Z
	2id0354O+1cCvUTj9Mgpz0emk9yMsZPoDR7exDkMsVQBbAt/On4Gim/jPMrnCCCsXfH7wNnbQn0
	aEMR0nEzh0thXnVREeFdkfjfC88tp4YGkJ3a8GZAhzzfED2lIgEdiU5b1MSLibBO8TSigRuqEWS
	Lk6nFqhj1+7bP3nyqjOZoWW55uw8uzeaLnFPnB/l4LjUlo/tRT8kGk7sQ4QXyHgRsxlRtfw+JeV
	XLaqJxMj/Yr/SsgtqTNXRvso5WVAMs9hfps3rz5stAEQ12E+VVwh13/95FwO84t+M3ZXhNi4OWK
	/SOESWtsO6Ic+3oSZorma7p5Miq3vjfzfjt/WDnMAvH3G1hTEY9pDYsQucM50iNw03kYYiR0uOA
	ZUnDwGdZm1/i/eeWMl/qKVWtIpbL7qR1q3X6uIrwux895bawN5jYw/ZK9mpVmLJqc=
X-Received: by 2002:a05:6102:a245:b0:7cc:cb56:bf83 with SMTP id ada2fe7eead31-7db48ea9c00mr609079137.12.1796809738205;
        Wed, 09 Dec 2026 01:48:58 -0800 (PST)
X-Received: by 2002:a05:6102:a245:b0:7cc:cb56:bf83 with SMTP id ada2fe7eead31-7db48ea9c00mr609059137.12.1796809737755;
        Wed, 09 Dec 2026 01:48:57 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm4888695f8f.56.2026.12.09.01.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 10:48:43 +0100
Subject: [PATCH v17 1/2] crypto: qce - keep the device resumed until the
 request completes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-qce-fix-self-tests-v17-1-7845dd46b078@oss.qualcomm.com>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
In-Reply-To: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2329;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=30DV3TatmaJGzEBckzy+MzOTswpOTB/KBoBu5D3va4g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGSQFqrv6/Gnf/h8X44wbIQVYABFRqQYYiY9+b
 3VmMm2jGKOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxkkBQAKCRAFnS7L/zaE
 w8TWD/49A8bdCirAaTVnmmSPD3IqXtLueWwz/daOn3qVDvVZDP6k6HZg6IIUtMjgUwy4/oZluPb
 YM4EPizT6o3VDMb2OyRU5XM7mSlpz4XZwdRfWmV038yP+i+GdvFvSkU4sDIIfZAz41/4Wr0H3gs
 /BjU1IaQ31ZFnR98I9iLotnbgzBo5zp6j3ytVi67osgPeFTkz5sktvZ/JsBRLBqPLQx1t5sw6uP
 Qpy46fTALmFFtb+8lRXBZHfxnQNlSeD0AjlPSjaUJ1r8PrmCiTKPcXFeLJgSDGof3j6eSNSSfVS
 4qnRPQpIai0yd19gTGX9hr5rcVU1wdOCG1PJEjf4jVadtcgt8VIkmm6mguVCdYTdexsIN+CBulG
 29VMfEDCVTjKBhmtpD0qYjNRtjMT0J9S/EK8uuED6C1neOv/XxzSeQowOIgzCmEGP9xGOmKEySh
 CRDsvxyl3RB8+Deh9JKdg0QahG7OCsEEOxgnV2HQm06j9LjxdjR1IdJc8PEjOqfgt+ngL/sw2wN
 /nnTng3Xn/jOJGSwHtp//AGDvaYmBVHz//nYGs3P6VkaxIuGlFPgeskIPCgv0QddKxJ2Lwdo6mW
 60FPrrs7ba84o+iG6HfwC+cIfeOkuloQ/08RiU+dhfkAIpfwtv461fDOThqWQBrJAiHZ3u2UYJ/
 GdKf/wrGLrjtAVw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: OOP664GnIbmw1d3x0ygLFzB28Qg9wVNb
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b19240a cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXz6yAA4b3KNa2
 08wG7JdirOCcylZzOCNOTB/VaLqcQwUiAvhb+/9mk7cshmGEA7woQr9B7RAnT7UuUq7IK8rflM4
 nFLmv0XAr/5ZhJJ+VKoLBIUusks3s5nDpEjr6FDWPMrvBHALCRIWG7xY4oZ/kOd7GVv8MckAS4V
 yVPY8XOAuaq3b6spQW1XQv8R0r8++JwxK5ba1HxZ/lGUi46i+zErqtQjnigpW3bbh2tWkJS+8qm
 BJVxEf6ETIVZ2zxPf7arw0sjBbSgyQ2gdp6CdHMGnnP0FPlJ64RhPSqrD71HsBJfNXzvr2fUJsO
 S853pdEkIZ+PfkftXbnlf8gJNveLLyp8xAgl9K/JpG3EDUeuSaxLDWL1ddCeT0wC63EXIy3Nbee
 /X4qNMySbqTbwZp6cQXmyollBYhClRjsFkKWHVX/6o0VQnhFht5Q0b2LpUZtz/QO740XG5xHXFj
 0NN5usnTEx21NbJ5Bog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXwBzTbeT7cnvD
 qfZY2O7SheaepAg8ZeXKB7a7wBzO8NMSV2RU24/obtRO5uFlGRG9BAOo2EnDvZnuXjyfSAe2vp8
 p9zDMieiANLYloVBBSNvwnyst3yHAro=
X-Proofpoint-GUID: OOP664GnIbmw1d3x0ygLFzB28Qg9wVNb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_014900_188605_FDA7FCEC 
X-CRM114-Status: GOOD (  18.29  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qce_handle_queue() only holds a runtime PM reference until it returns but
the request completes later from the DMA callback. Autosuspend can then
turn off the clocks and drop the interconnect vote while the transfer is
still in flight.

Take the reference before dispatching the request and release it in
qce_async_request_done() or on dispatch failure.

Cc: stable@vger.kernel.org
Fixes: 6f5569203bb6 ("crypto: qce - Add runtime PM and interconnect bandwidth scaling support")
Tested-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index ddb4df3d227f801e566422491b488c5fcb777717..204e330f530946988b831201c2165b8420f73ee1 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -92,12 +92,7 @@ static int qce_handle_queue(struct qce_device *qce,
 			    struct crypto_async_request *req)
 {
 	struct crypto_async_request *async_req, *backlog;
-	int ret, err;
-
-	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(qce->dev, pm);
-	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
-	if (ret)
-		return ret;
+	int ret = 0, err;
 
 	scoped_guard(mutex, &qce->lock) {
 		if (req)
@@ -121,8 +116,21 @@ static int qce_handle_queue(struct qce_device *qce,
 			crypto_request_complete(backlog, -EINPROGRESS);
 	}
 
+	/*
+	 * The request completes asynchronously in qce_async_request_done().
+	 * Keep the device resumed until then, or autosuspend could gate the
+	 * engine clocks while the DMA is still in flight.
+	 */
+	err = pm_runtime_resume_and_get(qce->dev);
+	if (err) {
+		qce->result = err;
+		schedule_work(&qce->done_work);
+		return ret;
+	}
+
 	err = qce_handle_request(async_req);
 	if (err) {
+		pm_runtime_put_autosuspend(qce->dev);
 		qce->result = err;
 		schedule_work(&qce->done_work);
 	}
@@ -155,6 +163,7 @@ static int qce_async_request_enqueue(struct qce_device *qce,
 
 static void qce_async_request_done(struct qce_device *qce, int ret)
 {
+	pm_runtime_put_autosuspend(qce->dev);
 	qce->result = ret;
 	schedule_work(&qce->done_work);
 }

-- 
2.47.3


