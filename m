Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751C8606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AubYBjG4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oy7XLKRm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OlMq6tk1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=AubYBjG4WT6Whk
	r4dr4G6dI+AD2R/VT5w2LH306vTy4g+BLwI8ElgBRxOjg96NIpRFZg83VKWq2mlIuA3oZJKcuIiCy
	xZ6tQKTmfZlJNsQ8a6W0Or1ZOw2sykcAeFLYqyYDVfYfkAbI3TGwiP6Y/6L/YKxJlEJkQSj4m5bLK
	SZJRtVl4xZFFLTgKJT4/jPVV3ZKjk0JZ7ZRJNxwDP4HLSZEka3mbUSfPG4y5kyH0DXVNhRIs6WGlt
	ELJ7tSSHAJJPsJaPtGF1Z94JRTy0iivZ7rQM7IR/zGyXbyM7Jy3fIhVI8231sOUqdLTdaU7U0fpN/
	ujqDprx2wpfSFm9Q2rMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQNq-00000008ezL-2H6U;
	Tue, 01 Dec 2026 16:07:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQNn-00000008exj-0zeH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:07:08 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6fqP2347375
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 16:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=oy7XLKRmft7gdYoA
	1DlaZBmj12IMJHna8egdhewKTl/zDKnaGImVgKb1c0VKr1bh1+bJkSuxbQ4L5ipH
	Lwos5dYQ0C8jdmfaCy791lOB+V+BadJoi2VbTg03UkcuhCvhGPYzKxtPwemgMnQa
	h6LzWwHq780WrljlROjrlUA8Af2TGy3dHX34P83O3/KCLRqikJr6Qh98NcRT1e/L
	PEEEi57ZLMA41/WTeXo66+r6fuJxC9ttdXht1Oqf3zLG7o3uaFZenHaZFnOFNYjK
	ER2FluviibOIIUfOzFYeHpKhGBO/6Tcp1wBfW8WAhqHAGRIKwmQqk0J68D5izudT
	y6VMsg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadja9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 16:07:06 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67e653b3a70so5066053d50.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 08:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141226; x=1796746026; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=OlMq6tk1ArX8659u74NDakgvFbeRfpiX16tkialKCs6QO4HA8pnA53DlA2GowrdgFZ
         ycQ31xjbhffFb+em1dvBnQVH17Q6BYG0vJGZssMv0CyaLs8+TAbptAs8b07ytOjOTqDL
         PuY5sKU9OXXhOPKllY+yguGXY8snniyUz71CnYV/dJM02VZSg4rsnHDdzvF03iGgXQOO
         YTLbmBLd2HxSOQvAQPptDMF4/tf3PTlxDljUO1lzA2b8HcOGmxr5QmF5YT3zX69qJzu2
         1RVwsuZwYtwJ/0IrWQqZBP1g8k1CMuG0refS7gmpHp/3gWUAdLwLqKXybNu42VbRYdzA
         jhuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141226; x=1796746026;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=m/L6pWXsegH79zR7IU3oM24OZsnDhKZx++jYVh/4o4NVqhZL45CrtzOlCc/FIY1fvk
         ggmrYYX5XzdxHbMmbj75an3JrAjGqOKnLMnZFm98Y3qIRN1YYfIo0B3DIIcuZDbje2b9
         pnjly4oQjmgfTQgDwpudM8WUIfnSRg0LMeUZSstgordpAM2d3OITNtyyyibL15dPq3SO
         N21jDujsGSIw0LZFGUZxHP1GSe2d6FcVOLt8JBNs4Gbd2DPIpekNk6lb23jLGjMCeJu9
         V+mpaODnZhLEchU3kMdkgpS0Eem7/Nya65/K9HAicaI0D+o33kLsyyKyFGiCnH6Xrhqx
         j6pg==
X-Forwarded-Encrypted: i=1; AL+hErGGPTDxYNkI9n4xYTQjNDkiGZFbjTlFOhn0ngRm822Kvbe1r3TTZfp68iUncycXYegWlkxbhnwxr4orOqvFMH6E@lists.infradead.org
X-Gm-Message-State: APuU4Z+fZEM4gd6OXX1A4GFJREVWqDqHn33eMApGyA8sutJ5Ydl7N0vZ
	lNnmw9byzWFTVvakPNqsSONIzt1Oi/2wvKzIB0/1j9g+P4jU41jgt14Y6LZejnDUNmwUf/0Bq9Z
	xQcRtm/v97l4DmW0hECnM3zr62MJRlG36IwZq8dTw3r/bZmizPDqQZ3czwLSwNKCT0UhP2Kt0Fb
	u8Xw==
X-Gm-Gg: AZFdTZcA6VETRhm8nRYJs5UcbSDii/xlvpIxWPD66nOSnSc26V30Y0Osq+zOLGLjkVZ
	ggvOav8h3mdQYL+a0N6iJbIi7ICvpr5srv5OZNPp0fFE63enZOzMXnH9CWioj6dSK9wBu/HPUl2
	NbKm4RC/8EopEjAjBuWZy9rIKHXrzqgZLJGlmw+qCmDybSzWc77kzHQZaWG7/BF6RyRDsQjKp1j
	ELAsHqQcxlblE1Gyc1EZLqcq+UPAyhMpy4wcVKgKMSZSNpgWNmAXJWCuYNpRTEsHGYwIFjdtsbW
	Vw045Q5xo2DdhRojfwVRBx/q7iYIMhSW3+adtuRo7rF02CtZQDPbUrX2UD6YcL1kjSzbbB9RTHq
	cBJRq8XScRc4gEf/fFhcBd4JWbzN4CgPqWI2MSYRgM9ItUzU3R872XhP2Bw9EEadFFVVoIWBGgi
	RDugT81RCN894T53MkX92iUr6cZ3JSyOcGBt0/E1/u1r2/T5PdL7d1G/7XZHFhSOI=
X-Received: by 2002:a05:690e:4813:b0:67d:ea5e:e504 with SMTP id 956f58d0204a3-67df45054ffmr10096539d50.103.1796141225841;
        Tue, 01 Dec 2026 08:07:05 -0800 (PST)
X-Received: by 2002:a05:690e:4813:b0:67d:ea5e:e504 with SMTP id 956f58d0204a3-67df45054ffmr10096508d50.103.1796141225354;
        Tue, 01 Dec 2026 08:07:05 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm846888285e9.0.2026.12.01.08.07.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:07:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:06:58 +0100
Subject: [PATCH v14 1/2] crypto: qce - keep the device resumed until the
 request completes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-qce-fix-self-tests-v14-1-7323f051aa50@oss.qualcomm.com>
References: <20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com>
In-Reply-To: <20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com>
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
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDvClXA/ipZG5Z666aBlJnVp5h5cSVB6fbUvXz
 Lg46w+qc8aJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7wpQAKCRAFnS7L/zaE
 w5NMD/9b65C8lyBOBg2Z/RrIaqLilMinE8dEWeIaOm+4ygYFUm9+ELJEKR8nyxfsN2W8Lnephb5
 WEemObd19168W7cg0hhz1uaEWpBQJskNKQn0CeNuW0fqRboZlWxIXzg0df2kHor2tPEEa80SaTi
 AoTjOSZImDfWbp0N1am+25KZ7OCtx+fIwaYClE8SDz9KyUb/aM/qlqPkKU+PMU7wa5FumTPW/Hu
 v6coC1yuajGrlxW1627LWTkjMmT2Avd/UTCHMQo1zXS/opO9p23KZ2wFkWlhlmeCTr8qJ67BYwB
 3QCL1b4P+p4zdkDGN66nFoLWixFevMIc4PWxBtPyBpK2mIQykFUl/cRzy78hCveLFd+vZpR2jBr
 ju40ZltHRhI9611Kgg1QPw9r7DhiSqb5/7y2O/vV7chjyBNEKpw2mzVq60i0s9+AaraxYTCA6gP
 nmJ7lHsL1u0WPZ65CcF4cLz79BfLwv0eg/UcGiVLymClp3a26LcLCAvDgiPTtlq2W+X3toqq05b
 xK1DYQXChjrlojCzJF7Cn5Jk+Jx1wg+kpdwLqXScxy4lsGqqNvcydvGi/1BBH84i/4yY4RS3IsB
 5jKuaHGEznARsP2vmu6yPvadEUFZLpYJJIe0IreCbogqzLWbDL5dAI2c/xc7+VnkhSUn1irLrA/
 k1I5i6ffNekw0+g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: RxqgkAfPhu_L8wtHw4PFqH_3lUiqSg8Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX57ttHUoT64KS
 1sXxo+EgfXKFkacqzbhy/7sa+2xxOgr1lEiFFT9eITEWHkKl9Pe68BCNktNsglzl2jYqDLyjKPz
 kjDGccrnlXGtUP29e+2lIUB6hlRs35IgQdqpzifFfCx50LLXb9Q7x0QMSqEhkhpT8pkgDCAb+wI
 kFqpBW8zdkZApfweAH+k+4lhjuldGQgIYZ5y1vwI/QhEvA+uLOEvrb07V40Re5NcpjR/w0MiY5I
 Ckoh3ySsDO6nuqQQ8C9KFy41TzID7f0HJ70/GZYKtRj0KB50gofLpIj5MVJN8QoKO6u/wVyg8CQ
 0i1Z1bfPwDZ6nG1pa59vm9vQQ2DJzAQfqYnxoQTMqp5T/VtVywVnBcWXkRaD1OqBnMr0V9QHUMU
 zyG8d8mW1HWTBGh4qu+nzXB7uuO2vjFAQvec3NlGx5aVYOps5/WMcvc8PTLbRRPaw5dz5znKh65
 KjkPPaMqS60WAktCu6w==
X-Proofpoint-ORIG-GUID: RxqgkAfPhu_L8wtHw4PFqH_3lUiqSg8Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX81ZV2JVZqkmG
 1SmjMiPPAmlQ3+YNMaXQgP8/nukF8foki/UKFkBrBRUtViU8H13ibnvVlRvn2FIl/kXeR/nnuQg
 t6xbL5aI4V4172nkIH8DEqx0qJmuRqI=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ef0aa cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_080707_977266_0AFBAB02 
X-CRM114-Status: GOOD (  18.75  )
X-Spam-Score: -1.5 (-)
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


