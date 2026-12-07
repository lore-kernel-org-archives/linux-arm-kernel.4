Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574E5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ov8Jx+3I;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pARyfpdz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTeJdUmP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=Ov8Jx+3InNmtMj
	daNLLJNVSV4HYXZItqBFE1VS/5QctB+5KK6PckBfoxklOxsuy+frQnd2MH99w6bydLFbwlS8uHZvL
	fumX/k+PIbPVVFgdeLvidOO9LbfHau0t7U370t3qphhX8s+kcBpMPlwH1J3j4EEXt1Ge8uRqKXicm
	YlKQhnKRUXwx+O6SuEC3yJaEZ9NOoV9Gp+czpBCcufmN6lcKmjhvlcdjdgt70h8KWC7wM8EbvpUUQ
	mrzK6A18hScAwqpsD7mdmwUI0HBeLLl1LIRsr8DZuIhlcCsu+dMlOYQbi702b9uScLHwTcJyExH3E
	8SGEzHpg5kopkqOa7ytw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV70-000000056sI-19B5;
	Mon, 07 Dec 2026 09:34:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV6w-000000056rB-1V9N
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:34:20 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsLn1900643
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 09:34:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=pARyfpdzqmTpI6wm
	7fFoVyV95C4HXyj5kMJ/H7KMi8b7eK712EGuwauxB2DStZvcpJK4JSMDFFUkSPrh
	w+BgE5zNG5sjkdFwfoo+vNi1WinONUA2RLizU9uxp7COrzLgEyANLz55zzDfcZDO
	heFZB/vvv2B2UonMGql6tQivNUKe239ZX/CkrWR/fVfSHxwkylSDHlq+8NJwF6h8
	TqBWjKikeTV4yK1bbU9DMbSPyySJ88okRaJbs3F+3kBIh240CWpvgFtX2BXTh60l
	h0VmbnLK9JB7R+e0iuRc85hEW7a92EcsHq/13BniOuEdfXT/DFjG6XdKf4/YV6z2
	bhQ7mw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0s2hn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:34:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so830966785a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 01:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636057; x=1797240857; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=OTeJdUmP+FfnmnGMhHrxlhivYIIjcT6ylMlGjWd6ylVTUZUYzZTSMsNo08TcdaMfGN
         Yh49DvomIte3MnOD2lszR8I00ulKUIxql0g3jrPKNP7sesaTTv984/zzQV6aciL6eLI/
         Z+1v7Wne3QuEerGa++O+X2aukzypXssFj5cta1oWkVU2Vqde+k1SOtYn1/X73X0sjiuI
         K+w406ehUnnA6e1xyTsP+xTP76wbmG2WiMxTYltFwciK5OYkMX/IMzCRWOZIV17Fc2/7
         AHvrMWef0k2kAxYXTdOkPc6HXisc7p+pUxNeUjTzTi1SqqpNnwmBpAtxKwob/H3QyQyi
         NLog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636057; x=1797240857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=IQl8w09GWheqZ/TfjTNVbAMmVIF+lx+HpS77UZmxuv7VbA8BmZ026fTuekI0dV+8Qx
         dxnlwoMZ+aP7tNSa5u0lYf7gaEm47dmv/db6HCdW6/IjDkFZvgC+UKkIOhIQk31zftWO
         oaEl7biTHRGu/Ex9gwyNiDa9EsaB/SnvT5bFK5WivHTEP/b9aM9EOrgvQlzXHimojnhl
         8Qd70kJi9UcC16UPubZ776nztbjsj+6QZOTm6bR8ZHyXMq8zkJu6kaeCRAdJogmUbecg
         8PayxkDHh2z28VxRN98QBSI8+AqXiHuGcAVaXQwn3Yf34UWUojpV6zGhKiSDkeenWtXd
         ehbw==
X-Forwarded-Encrypted: i=1; AL+hErHvpEtVRiGw1idSfb2bQ1yLGimuyd15hFpVVoovKA36lg4JhiK9Olan/ZuZvrelxsQ6bxQkWH6Du/3jTZ30wxED@lists.infradead.org
X-Gm-Message-State: APuU4Z8vrCRwy5JelPAhOQoNG3zrMLOQUyc5P8zJKN6QKO1hjTHNEfK0
	S1nZVyuhnNAKHHpUG8oXJtjUYZF5QVGHOSZ6kh6ZuNw8Jc18PmrI6ZptF7qWiohc0NnralDyUu9
	vg2SQU8YQUQowPuWdNKfAQQFWaODFh8KSza2PRHW2MhZ92VhTHFqqt1OYQzbKXD/+AJI3U325LL
	dO+Xu/rjxUDg==
X-Gm-Gg: AZFdTZc23QXX91kZG+jxI8B9iXk/6ZNGuYPblLAnuXBgZuiEpCnqnWcI5KB+Z6vKrE6
	CPc1V3+wd+drHPloZyolwr+E9KuAKlUyit4IY+QJIb7OQ9ussxNUlGS7wI9rK/VVPpiq5lpXGHq
	zZiC05eGz+cZx+eDmdwA2qAGOk64awyh1ewuTpGRgdQ4GTOXe8sfSlscFFs44HMi29doBYJ5OmO
	LZzVHlyeBQn4/l4K+CubsOJAX4VvSlsOltLrcpAx4HkUTS0TlSwT72b45x2avHxeDELxRy46Ysf
	XQufyrQ7MlwqMmlk0OB9iU+Yd6nOFKX9iEvEWEsHHyzCuvWsmIbYvqq133R7beOdfbV68nTc3Vy
	HGyaSByM9+L3wBdnxezlFE5q8PEDXyy/PQjcw0CkDUhVK7G4lZaqlOSJ6PnD8WX0m787oA7IYwb
	NZ5f/0s8TyJ1KewpuWn0J4BZZ63cSu5GsUf1DYubpcdAOySdVIzJAXy4D70D7TcK4=
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr1451249385a.54.1796636056624;
        Mon, 07 Dec 2026 01:34:16 -0800 (PST)
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr1451247285a.54.1796636056265;
        Mon, 07 Dec 2026 01:34:16 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm114325975e9.2.2026.12.07.01.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:34:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:34:05 +0100
Subject: [PATCH v15 1/2] crypto: qce - keep the device resumed until the
 request completes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-qce-fix-self-tests-v15-1-3724c40c8844@oss.qualcomm.com>
References: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
In-Reply-To: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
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
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrFn2Sey0hzYgqtVZTBcNcNMbpkOvryOlCQn8k0
 0PZ0l77PbaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxZ9kgAKCRAFnS7L/zaE
 wyEVD/4n7FPBhVmp44B1VmS9Fo9ax2w88JN1Iprfu092cnHGXK3BOhqh1PcPkgarvJRsKP7D00t
 Q3GaXyn5A0AcrWXTF+3Z4FXsSi5zhMJZGaLkUDLhD33D/amzJhxpyova62naNDK514Bw72y9hKF
 W43XXzlWlA2uSpBraxve5GXwVg5aTmImPSp+r0gyvxRoGXPe4PDj5sGzTsLHTltNBrcswVbhTRC
 C1tnBMaK3p3+/MIL2uCA/Nyd3il+wYaoIoeB51eucNf0ARUBG/8BFR+E0EW5ZmItmyiVK8D4AXA
 5BeIoVrcgEzLfNlAUrMe+ixTQJVMcGZgcL0yYnX8hdde3w+llhFHf2dDUGcP8u28zhaS0McXBig
 mI04mLy7Ms5NIhCxedZib60KPIn/wKFxdL7vmaQgCv76Bc+6p0aogQhaJ4JV3tWli7OH74HtpMQ
 5WtNi+pwqMJomXg8j2VBw3N9wqfr0LygAj+NWJGu9YgFwyqUwL1yssIt6MVkHJxALZyszPRpKoK
 l3tnqKBIwNf8zeWbj+Fw9YzuIhnplLetPr5WS0CVGwXoC25wogVhRe294Ox8S26QbfUOQGwW+wk
 I0oR/Ew8RzKxzf647uOiCmjFokSHMLrw7rURXGMrqwXDejlDepJQQKmGSCrmfhuN5ZQLj+MIBC4
 jFv5y+54aCDLpMw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXyYiqZXQNUulf
 ZtKS1M43iYLYfmbfy2MTiE5dCM3Y6J/sEN+T1AfcAKQMygw6oPHejhpAHftiRvQXNNFlw/Ufr/c
 MZ7dqZklZvk5Kt733rG6pujmmnnWka4u+2Ww5YXXW9VujZ++SRy7UKwiiMZzqOn+7W+kUybMGNG
 uDmti0GxlOh3DTirCehFwuawYnFUoZhWUv/vtNp66qwn5ZxisW3o0s+dHTcjO96Kwj9xkBFvIdl
 q94ZPWcLlW15qfUz03FRaLbsoyVKXb0zVGZUFm10Z+jTn0tzejAv1Qpv5U8JXDfrl60UBSKXcO7
 QBHjfvfCn3323SPqXYuSBBI2KgwmxEztaxHx+2tX7tdoAGCF4qpw0kcB//lITvESPdkOdsee3Or
 pbinbzKlMLrrpXJ3zl++03bZ6Bo1oL/BwEbv+nCx4ILiXmaQTRoe/wWY4Pa+uvDZCSLcTEMODUn
 xocHQpW1Jv8vdhSvaog==
X-Proofpoint-ORIG-GUID: GwFVfJYMwZB7HuVoph4feD-jAErwlek2
X-Proofpoint-GUID: GwFVfJYMwZB7HuVoph4feD-jAErwlek2
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b167d99 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX25sOpZaJ1I5e
 Bgzj7NxFXLxnJ6QJmLqZ1iJtDn92wqUfk4zzZbuJSIjR6dFt5ex1YU8ISJmjlm+s3et8FjLtsAQ
 CYfCKVzHWuAcUxugmzyJQ2B4rT2F9zM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_013418_405382_C92A0E6F 
X-CRM114-Status: GOOD (  17.96  )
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


