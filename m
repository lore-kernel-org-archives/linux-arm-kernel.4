Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F8E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xj+dwK7P;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPBGOtZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WcdiAT+7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=xj+dwK7P9K4ARK
	er/LS9knjwG8KKVfJJgjAXLpB/ISVZt88eU5NaRzgdrujtL+DAa3vBF79bRM9soUFlK96+FKR37uI
	w/YGSArY0W3gL41oT/WnasCLKGR1aPkQ1qiZbOFR3I8vEMgglBscuM6w0eCio/V0i4DyhrTcYbnrG
	REeG6mJ04nYV9ipO5+9rPTEKk2SzgN+4I8yrWLHN8069mbUU8bOzWLDjPBSTD7HsHrov7+SxMdRTe
	0s2TPZyoE+4EcisY09RmqZHTX//eDHyYiSXKOqb594fjXvFd+qmeGDUXM2XGL+3VZlnDUQxNZwWx0
	bdP/SvOeKQ7+m3vLPaRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasE7-00000008jkZ-2D65;
	Tue, 08 Dec 2026 10:15:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasE3-00000008jiy-15l6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:15:12 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86OM9p1776120
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 10:15:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=LPBGOtZ74dgjMGa6
	EoRYBdJ6fiB2RsXoIgffzn0iAGf5cbkiAaMeYx3K3+1fpkJJoC2A+J3xp4HlroLg
	4Rl8W309DxQ+9juBk7ZpCsPD7WpNaJG5HbHKZczuqUyPk5Jy6oAbwxhDrlmxstCt
	kqnK5aeaQWZHxOLu8J0D35SVRmXjSqRn1ssNNY+iMkwuLKb0zdh02F6QH8wEe0IJ
	XXFUc6efTrIG48P7EtZNQjBV7CUNO4jCQroS4LzcXdnrKMOCD38yfPi9Asw8zaMT
	vVCGoOpRN4MIt2b63zum0U6ZOD7rvu9K1vsMNOq0EjI9P2uHtDKRTFlBo2irv92I
	z4zZrQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hman1g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:15:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so1003629985a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724909; x=1797329709; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=WcdiAT+7EEXzDux+xmhTBQTUgN0liYfNqIG94dc93xZeOshYV0QBAjHWmpY7/tTxbg
         6JNn6HPfWhTr5iREHo76LIM7/goZBuoH+7n9G/GgaQ/R+7qmlSwefWrk4D70pMjILVvx
         fYLDgX7m/BTh69+E7Yc3WpY1j+5paJgKzhEhfSI7D0YrXNwV7Faqxr2Vi5gXXE9HejgV
         nFpUimwa/JQz1UGV02VhGGAx5wDKN1NBFcZwOKBZm6IA6i/g+TqaPN6kAK7c6gbz2Kep
         eb41o0fakI0CKd3wBIPLHh8p0jalrEcLdhTDGQxeEaZmGXFuR6rpWFBSb8z94D4FvkOg
         LwHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724909; x=1797329709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=jJ5vCw4Gx0wj9+u2ACL7pMB1Jf4y5bwa93e3LEzkT4+wNlsV7PmJWCyUg8PqPQtP/o
         ItdnBDy6tfuzkHqbqr8jMybFFnk7BPtDagC9NaG04Yi25O7lWNjBmorm8LvPClcQeFmR
         ei0n2fhlFY/9arNSXS3/Xrcn748LO1DdX379NO+8vil/tYfmQcFsnD8MDnYVVnO+xis5
         m0BLn1fFhdn5uPrP0B08wzy+WARc7nwrpIkw5EUQdxLqZmqpODQ427rqU5ayizGoJTM9
         xUlqyuOaZr/rBO/MWWPN+ZGXAyiq5runEjEyIC7Nh3h18tQ7svqgDt6kPWnSwlHdXXox
         qsPQ==
X-Forwarded-Encrypted: i=1; AL+hErH07HsDCoGmdniroC/fgTHJY2pp50aZ25L0hQVG3xaRoKwDgyzkpjpjnqvD2tkKsVR91dAXgh2PRii3JBcKK2K4@lists.infradead.org
X-Gm-Message-State: APuU4Z8qhlDsFOhLILbzSYSRcfO5+HAO5FiFQ4lLu9ATcNBY7t/1zVki
	c8MWqj5qyzSu5GMj8aTpe7i03TnILE4/Ndi/ZzBBiHyvgCRwTlz+MPODtAjkpKF2+avXGJ0fWN0
	dY53I+mY6HZqhqJ75LFGJhV4up3eRB1Q6Kx1xWj0bCBEIFy0w5FweQOVdzq2CtDE6qNjwAGbr0H
	CuKw==
X-Gm-Gg: AZFdTZdvkXc4NXDClnqCAzcf+F9+xqg70fdtca8211grUyHtAEx1uPhDf3L14AdKdP3
	2wvcBD8iFtuh2w4pPxLsVKfh47CRJ2nN8L0Q2v3qZ5gvm1r3A5xs8WhZ6gdBCh5D/M+ERSQ08Vc
	yg4VwyZLtO8bHXhf6nYxdi5XI9S7JPsogXsZ5BAQ+GAqwzgEjdfnNWba/AsQqpD+oKIk7sH4zD1
	dkR4Rs3iFfJZf2/PDLJurmjkjVBHPPfZ7eeaDgaDJjLr9ywWpKrAPyxaXvTkS+DnJ/fel0zY/Vo
	KUs+g3XEJ90+IfePQH9xWA0HiE7ZDHUfIUOupWHZV0HSdoyYdMaPeIuuhU3dLl99uxyVNmpZvWh
	+L2ZvUOLz8kREnmi2jhaY1zUK5V6aQw/jVluRo7hlumWXQMkJFs8e3cyrLXTz+eK80GJBSCBXaO
	T05rOGsdRTc0MzJDDe07st0zIweC5gUMl3rvF26lBFFTCKHNRFqotcr8oolRjLu3g=
X-Received: by 2002:a05:620a:7083:b0:936:ab1f:6aa4 with SMTP id af79cd13be357-94a826b7a0cmr1886894985a.1.1796724909020;
        Tue, 08 Dec 2026 02:15:09 -0800 (PST)
X-Received: by 2002:a05:620a:7083:b0:936:ab1f:6aa4 with SMTP id af79cd13be357-94a826b7a0cmr1886891185a.1.1796724908503;
        Tue, 08 Dec 2026 02:15:08 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c126fcsm54133555e9.4.2026.12.08.02.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:15:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 11:14:59 +0100
Subject: [PATCH v16 1/2] crypto: qce - keep the device resumed until the
 request completes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-qce-fix-self-tests-v16-1-e3e69a35148c@oss.qualcomm.com>
References: <20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com>
In-Reply-To: <20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com>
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
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrF9ioRpXcArRbDwJR8n7Vl02JMWdesDtxY3gay
 KbwjTm/5wyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxfYqAAKCRAFnS7L/zaE
 w6fKD/kBYWaqzLx3LUa1ui/Jy3uuI3cSCN5UqmeUrrVtXrFWJLxyOP42cfkoyKr0PeO6zyk+bK7
 gXzKYQesII7DrCgRBKPxP76/4IFhnvA5d5U1lfALW5MxE1dk3tr0LohPQE9DWFOGrUQiVbK6k30
 BIRcf470F0hEfuC3oiEYJ0O2TT3nMNHHX9CS4OHo8Sb+CwFO8B+wNhZ5Q87tXBxWpGEPsPI0S0Z
 ZlVZn+/8eqAci3vGaUhDm990NXHEETrfbgpWidewspzvJQRrCYAC2BP57yfvxpxHrfJKNkui+8P
 2U7ASiIo8GogW22aaVsfVGvbF9VAuV5gb1JbHAcbaJhCZMcQi5639uAzIQ6eKMdK/g0NJOTb7j/
 gKt91lsoQPwdkW89Ne6LQo1NOAPprZXDPplxFINuGlwXuYV6frJnchZ/PneJyaaZ8N9ChI2GvS1
 a1JcnGoNP9od8c2/3MPl7XpB3+yA7EflUuQeD/SEy54z0cr+NHKFE52WepHyjS2Td3fRxoy0k3j
 ed66XkMqHDCmj9kRpFFo81T8ICag6qSYyz1FHkMORnNJeZYjv4DFdZQpubqAJn2IPB0SjiE/skP
 Jd3g6z8NtUAACMCRjUFC0ETNVYL4cq0L/sAO+3hphMJDUU56ZlogDanILmgIJqZcIWfpP76ZIyH
 FPns0Kba7iicfSQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17d8ae cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX3tI16wlBB5/y
 q+Z7z3hMTX+0/FJnfN4R30M8dUEbmxeBo+36v3jqARNpMxT81XOEjRckPEpvLRs4BPAmsf6FG87
 /rObbW04oAzoahTWBk0GGg00fx0S01o=
X-Proofpoint-GUID: 0SbVE-KxMVIS-y3V1QcQ4eU91K2AE-2q
X-Proofpoint-ORIG-GUID: 0SbVE-KxMVIS-y3V1QcQ4eU91K2AE-2q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX0eHaHe7gxtvi
 9IRZD46ZDEQkFsT3YiRLJt1p8W+VwIIDNRJ/yOqRtk5ZoEbxwhYWlrJLCZlYh3VR1sUOpA9DTjm
 g6kB1Z3KwiCg/VHX+Wq6otNyZXrKjWcBi2ZQMjUzVgebXMwusGcwzjhCzOaJKFf1LUxF17VGWbT
 3ILjyYPG/72THn/izvs4417kIgCuL2dnuRimm/LF+kJIOaKKkdPUf6btYGy4qC0FwylLdmJNujv
 0b4T/cfC69n/wdNHfXgfIsTfr0iecpxa9utxinVHy+wYKPTMsTonYGuDru5AaY3LYg1L2/XR0j3
 aYNqevxLk3sE/kKBPsfKlySW9QEdwfYcLi/gkZp3Wp4IOAwMVnkkNOK53nLsea+L1A0pHz/rETh
 p7sO/aIz2jCs349F16+URZWA0rYWeXPUNj7zO8ahKAUGDNT4TJGeD7ZdcpoZYCi2hA+y9GRaxYS
 tj+TahsoYnNuIyhLYnQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_021511_310788_ED0AF37A 
X-CRM114-Status: GOOD (  17.75  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


