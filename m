Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866D6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dfN5QVtX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U0p7FuB5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MwVHLNu5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=; b=dfN5QVtXZEmf9S
	A1WcY+EyHfEdAjLedp3thazQs5DQEJZUeb0zflCBIlrh8vq14gtr+Cu/9ZG0lDcLpfpRR5uCvvc0c
	C/thd2jLGe3sQ+VdIPBVK1xxm3SRe5zfSKfgmfjHKUgqZ2OWZ2ULXC7Sx0DxBQDC61shyWEgXTn2B
	SzkvgUEvySosXMkU8fD2BmF3wcIwvj7Phsx2+hmA5+GCkv5Qc9Jv8QSU6JTd7HTmwILSh7nYMfgQ/
	csaOoory6Xv5nJ8WI0Q0a7VFQiwMHFqKhULefJjJKtutD97sDlBP566sAyPovMJw6BL/3dA5bTXDQ
	hEs3NFGbsnrCssQ0OQaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJI0-0000000CO1E-3Oil;
	Wed, 09 Dec 2026 15:09:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJHu-0000000CNxY-2xgL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:09:00 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASTLg3665855
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 15:08:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=; b=U0p7FuB5u9DckdL+
	iy66tuKC9kJGesnTNbFBhPKS4VbJ3qnbYtujRbLmcckMKsbfuOC6ljiPVsi8F+gV
	jEaXvXk4/hSP2dDgCzpHvfR9/I07CMuO+Cm+1E77i09/k8Slya96jpWxwZtUCVX/
	JQ8gR3+f7Z4JxQB13mSmv/+DeIr8EbUK/+lBg6dI8uygFOxdd1GhHhAL0o7yID7z
	g5tKsBn3xF0jzXoWFxO5aIDiaEinpYGQmnu0AhEcw/zfscx91koGL6quds8t7jUA
	i+GwHJq7grbvC6bU1PVJJMppYcdyKo7z3qyaZzM7tb61angE3G/etlfO2Rg7FmQT
	yDasuQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab7qp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:08:57 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67bda487981so1238294d50.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828937; x=1797433737; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=;
        b=MwVHLNu5PPKb900nVn8ppbbxcdrzJCvnuYZrHEArKy1f06JPUlNZefPWv7ZqWjVcf8
         tc0jT5C/hDs/adHpcxOF7fKXw/9idiuaqta/eRZKFHrekBCp8VjjD0mX0V4MU51kkoBr
         Aghj1wUYrXP6FURreo6RmZczv7BnwB/F0zboCwGTaWM89lHZit2QYbFift3yEnF1hKrp
         2HK/r93WMReyDOXoKaJ5Xcm0y7ImEHbYfoVfrAFzQEPZDWwMJu7XX4DlZM3ReHAg/ANy
         QIhBH+WEd1ElZFkbWHMAp9HrcNYwi4lHsnvbNg55c/2z6KSIIafGjJZHTHWvvOlpAO0U
         XOKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828937; x=1797433737;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUKRoroBP+Q7HnlwLo/1oh/BrH+o6guK56jhm/XVaUU=;
        b=roHsWT43Amy3jQshGeOmivvbLv6dnw/OZzCm7nG+T9HiXkbmV/94wqPUBAznDAgl/X
         +EBz+zucfz5g3IFtaEJqiQ9z0yuaY6RWNvIzCf9uXhLTZCavF8lQXrG1Cn02Afm0r20w
         LfU7wgG2rKb41z+b0finM96o9gTMI3jBv/ZwwCkMfx4YrlpVjDfdJLITIjl9g4woF4qD
         5PlX0mhqKjYB+qDlTfUtCmm3g9xfQjXC1TSdqg4UGn1uLczOyqlOnNrZDItBvd1xfb51
         rtVXcX4v5lrlZ+6f2GYl/NAXIt9C0UJlYFElUo6B4m4Eac7Se83CvvoL6l0G/A3XzV67
         HBKw==
X-Forwarded-Encrypted: i=1; AL+hErFON/Xa/CzRIvHzW1VAwQjaOxAsNrua4pQnZNOSAB1VYO/Moi1Qxzr5GdgYDfjJKAZqfQO4xtCojJdOhkERHZ0l@lists.infradead.org
X-Gm-Message-State: APuU4Z+EABNs+EJAByr5dBJBNSSaqyjUwDGHXda3N3UlMgmuGmnZfEuA
	F8KN6qUlaa3txWmOlCBAMdlIrL4b1sKK142dlBE5DaVILQC0V2Ns3H3z8DOc6HvcSoJpAesbyNU
	abB1NGBt/ndnj0NQeuXTlfCN/lP/+81Zmfsg8Rel529Nxp65O6K+kKA+Ke8+SbJxYLBwyvZx61N
	7LYg==
X-Gm-Gg: AZFdTZdGANWP3+oKdv+fHvsusEi9j69is9qbNNQPOAqX1nsGhRvC8qhwQj9EhwIJXK/
	u3seiA8VbCUDVohuV5+3HK2k8vY/bJoKguIQlhamT3hRGjdYfrQw2K6yH4X1xJL8rg0xojGRVYg
	lY7SV8CVdIxpbXZAi6h1nx1uNee/YlO2q5BzM18hgCgzDnQDT+4S0KVmQnCBmJfSnhdwf82BjQl
	ViFETwoZdAdsTrD2Im+J/zoyK4TXw2or8qaLQZ2m4zrvNIv69kospUUdsRYF5wan1a4jQ+UXJcj
	rg+aw424/EfTTh6jY1gWAWFIhPIAbYSuLSuuXlSfWheMrsfh5sN7bIatF6hkkaOI0sgKahA9J54
	Qm4mnxTcDIRbaQcjJDgZXTG8SSysZLi8xivdB1BWpJPRwSE+e3VDYgQJzK9hN34HRKhi/U49oDJ
	GupelwpongpxOUUCwimVxSCXFq3JTbQuuz7o3QtigThhIicgG4H7d040+GJDUJOBw=
X-Received: by 2002:a05:690e:c81:b0:67d:e933:44bc with SMTP id 956f58d0204a3-6802da8c0d8mr1071476d50.31.1796828936885;
        Wed, 09 Dec 2026 07:08:56 -0800 (PST)
X-Received: by 2002:a05:690e:c81:b0:67d:e933:44bc with SMTP id 956f58d0204a3-6802da8c0d8mr1071439d50.31.1796828936477;
        Wed, 09 Dec 2026 07:08:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:08:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:34 +0100
Subject: [PATCH v25 02/11] dmaengine: qcom: bam_dma: Add
 pipe_lock_supported flag support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-qcom-qce-cmd-descr-v25-2-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1807;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=YEQ/xy7ZlngXpnp7w2uQVk8BzkTeEt3SH+dewZrdVkk=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78vxbLGlWptZlz6SJRREL8C1iDr1vkUva3v
 sl9MW2bCVuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 wyJdD/0W70t3UfZN321BPosipoJPHyeQTsD/zlenzLpIs2sZa2is4Ubfr87nRYVwiaGYsgVVzJ4
 01ggrc7AkF0ppUXiIiII4r6ULhHlhkfntlFcl+8xLvITe3oOBkdRXsaki0U+f5Gmo9DC/2fzu9q
 SOo5If8uJY4wAsnCSZnFlZVPqQdzmtVGDcKc1QKuVru9EXPT0SO1RP/FRKgDFnU5prNGT5JgcWu
 Avze7Z0jYsJa63OKPj6RUbxCLQP5LhZsOjDdwdaGV63bwwkqY7QYrkcy6YhKRvw+1oKfJFHLXLs
 OEToDf5Kp0Pn+uchvTRrs/plrgrvVUQpm2fD3exsA9StCXO+9wfDprHI2nPFnd8UKOA0SJG8z6I
 nRdSgS9k268+MexM1Yqk48DaxyAkFK9xpfLUWkStFcrIkPG+C6v+bi24HJ5xtO+Q+Z7QSKxeRPE
 YBQkFG4xtkau78+9ViyBJTIUBG5JW9SIbsrTpqNIBl3b/RkY6C3t7+0Uc3RyGJp9OEFIpnIshxh
 BJ6GJyj74lgGDjZ370KIPpy73Tj7uwiHEXetwSxJ09OQIOlw+53WCh2cZUF+3kse0tNMDNBVRTj
 ZvQVO3XfTXl1Brsh1ZsRmxMh+Oh8hvUWKfbTQ6gZzW8pEUFEFGVKz/eo1wz4tXeO9ZQYWTxdue1
 Jr/dnxgFkUV0WKg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196f09 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=59KIZN_EGYqszQ9KW6UA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: zlHQDTH9m1vej5RpO6T1ztSeiRKXrBvC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX2EqrWZAPaVzL
 Cxt9uE50etMO39gUob2lx2zgnPyKlzZgESMenlkOskXtyegC/1dyjWTqKlRSjqvpvEs3FvvF6jI
 Sa6Dp9KUftnHN0giA0usY/Y06BVSUNj1HWr3VjLr8saIHwDTBCZ/4rdadPynHEEylYVWV3XzA/S
 iciGLQH/QcVcBLQhsj6SOLEUeDLFWQjq/dn42BqjQtJbfMFcdkPKFCQWyWveTS8rLjidwYCotYE
 YgwPsDj9ZUdFOVi3EW++nHYRCP8uYX28mzNp97ge1XivDIoezXxj58MWQxqcGy98A0hWUbnejfB
 DKRjk/T05QVcMvE2oJ+VmLuJ0Wda9wfj9KFz0mB9REl+VQRYHXIg4F9sFaxzXbrvyUe4z2QEVfd
 T2Dp/ofqzP39j6JtlBfzbE5bZFOqqbF1ZPdYmImsUHyGZs6lbKZWlqLAiTC7InR9c7O/xSnWVp/
 g7sFYrDs5CEQJcoXeNA==
X-Proofpoint-GUID: zlHQDTH9m1vej5RpO6T1ztSeiRKXrBvC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX0LUi5aBdA2J9
 NksKxxdXNxq4hL39yD8nwTagsCWwje1xVrqh3yZ4dsVsMgeDY/5eXUt+g1n78VLF9S8qG6zYY5o
 TnbQp+3AgBDLDAaIFnbmHKWmtwQp0J4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070859_034979_223BB3DC 
X-CRM114-Status: GOOD (  15.15  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend the device match data with a flag indicating whether the IP
supports the BAM lock/unlock feature. Set it to true on BAM IP versions
1.4.0 and above.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <mani@kernel.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 5f213cfeb036c505f6826ff36bd9cf0d7215d4de..a501bc009b24bcc9e0ad8531c0dbbdc067bb5d7f 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -114,6 +114,7 @@ struct reg_offset_data {
 
 struct bam_device_data {
 	const struct reg_offset_data *reg_info;
+	bool pipe_lock_supported;
 };
 
 static const struct reg_offset_data bam_v1_3_reg_info[] = {
@@ -180,6 +181,7 @@ static const struct reg_offset_data bam_v1_4_reg_info[] = {
 
 static const struct bam_device_data bam_v1_4_data = {
 	.reg_info = bam_v1_4_reg_info,
+	.pipe_lock_supported = true,
 };
 
 static const struct reg_offset_data bam_v1_7_reg_info[] = {
@@ -213,6 +215,7 @@ static const struct reg_offset_data bam_v1_7_reg_info[] = {
 
 static const struct bam_device_data bam_v1_7_data = {
 	.reg_info = bam_v1_7_reg_info,
+	.pipe_lock_supported = true,
 };
 
 static const struct reg_offset_data bam_v2_0_reg_info[] = {
@@ -246,6 +249,7 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 
 static const struct bam_device_data bam_v2_0_data = {
 	.reg_info = bam_v2_0_reg_info,
+	.pipe_lock_supported = true,
 };
 
 /* BAM CTRL */

-- 
2.47.3


