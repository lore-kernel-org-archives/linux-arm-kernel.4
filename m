Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2981B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tE6zoXkq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYScxxBs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCVQLdTP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=; b=tE6zoXkqQmn4XF
	ehw3c31jFWEmTRBk0VoA7ICPtnlq7YYnsreUJDWgRcllGDrvQIkR/FFhWj2ef08EVjWqhakd5qZu3
	1wGZkFc48JCbvlZW1yaZD5nHhNJfMPD94PXc6hqyUQ8GQU5q5T7TSqD1ZJPWfQFJQ1jNGahrPRXOM
	atS4JuB9OVf7UADwuXnBMB4VKAlCgZHK07WG086FSfQgIcujM0uXtfosqhpy0Drw422dA2CS12NVV
	0/33gNKtB2b8srWFeVNd5l4ZV8owF7CmB0/AlOJ5iuedvpLtfAs1HrdqQDxVlhGxZ2IfkS6b/xvcy
	0popLLoHq1mlOJqM5Opg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxsV-00000002vbB-0542;
	Sat, 05 Dec 2026 22:05:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxsT-00000002vak-0HzZ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 22:05:10 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K67pW759753
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 22:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=; b=XYScxxBs157pT0Cz
	IuYZ4INTKZAF+UeV2W/MoTScFlDcfnz4dBsZWhGSSq75r6M8HdpMvEpUpJ2vP/yI
	3inLXZNFX/9SFRN6+ldl8YFcgPdVz7W8DSGdeVrfpAaRZrdlQGqjUe1ZpBSpAgDI
	EWywbn6wfxx+OTNuvF4AMSFETafZWLd44xbSJa0+aEBz36z5O7oVP7kgfXag1PN4
	E7qYruZb9MvBgzo/j29FCjvh3f3O5L5vKcEIvOdlUH/tehr6iodDzo2fPlTyRE8t
	2HdaxvV1M/Z8+40G06MTHUNMy2FWLIgtrtL3JNfGCB1hQEmpVkPKGSxdMdZtiMLc
	RM/Acw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvt72x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 22:05:07 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d7d7608dso1292721137.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 14:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508307; x=1797113107; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
        b=cCVQLdTPbd/vojjg0fu/jpksLjJQZXqCheppbrKQne2VzPQZWKtyS4LX0X8OQerOm8
         zNB0CEesCmoP9NLedGPRGhMHHh/Ybse7v279xtWWir4FiX1+TUhxjescgQDi9rZATViB
         e7Nkp10m2wEl5akMgFBBWckEg4Klu+6xfqwNebRM/1H60H49yJYgbDe5qD1OZ9qm7SjH
         zDTjgCujpLSzc94g/OyZfHOK6qHUU01YNE1MFmctUpACy5/Bciech96kbIoRbd0DF4vA
         qmP7MQZwBkc1a+f6NWQTZeVjH2x7PF+DwmkcG5KFDqE3Y6QCwZzj0uHp60+cWvHoYd3Z
         6DKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508307; x=1797113107;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DU5h/8yCGontoWpB9dV/XI0oVF0vjb0cFw+zsA5Qn4=;
        b=p3DSs7IxYJRMOdncDUV32XFD0clOu5O52NG/4Bz5HbC7QWesn/HVf3ZKVjdWqSec4v
         ZcZJy7ZFTW4rdiiNtdRpJSbPH257cI5RJ0rtmXvLAmInCWQzuZc/e/JiC+3dgK+cVG+K
         oeRHRYifYxc//QGtg4RoA/vtefemPYutudQlmc2ehbWh9LctSbCLgSrQOL2hS1D2rrI2
         /e9l9BrJReZ7USHlQDu4HOKN6UIu4KLC3TtYMLBcHSgxf/jfkGPDlacVtf0fd7tPQedN
         fT4k6tGKkGIsh9gb1MI9C8KbUvGzCSe4wqbbrU+IJTx0q8kxrrCToWJtnLdUtTq2ZpcI
         UytA==
X-Forwarded-Encrypted: i=1; AL+hErFmWEXy2NDMF+PfUzMCRzMu4+2vIP6INhUp8dWjMvL6jnrSmKyk64VHWVgGzAxVyab62AmN3v/Wlf80UJCbcFd1@lists.infradead.org
X-Gm-Message-State: AB4q+uEMmenM4YH9XhPVOV3QBpPePDf6b7LxltbomSnRNt9WRcQOAhga
	6P46a30I4HMwsf3PfrWwpMMZ6TAcDkNf/1KyK86t4usg1+1gaNrTpLKvadDD7JhwvbJ0eBQE4Nh
	4FVh/QpslrfaNoPSfaT1EeK+4t30Hi7G+w3HcIytKR/m2igXfYESQYJ4V9rqEPoRS5bRNP6zfJB
	H8Uw==
X-Gm-Gg: AZFdTZf027Bi6NG5MnCe6K7eNwJ/yLLpT47vREMutxAhpXArWMr7grcVDqu3TurekdR
	A8LfTwqr0cTJtdPmNUC6xIHrjSLyZpOMVjEIlW/ptZDdn0G4AbLg8TYjTSdzmItEGi/nrMZYPdm
	YVW/4NbdAzW9Xzi+aqu/INMVTRyCuzkMbgM0RZxEQavtne7lvwEmNTeuC4X6x75MnnIk06zRJpX
	x0RarECLJSics/piA24AQU6BORSQyMVk1e1fSPjgFeoDi7zG5BL04c5qN/L+eV3ZFhOais3Tv90
	Zv4gCMiNpOhXfZK0XOlgwct29HvR3mTx3zux3DqeaH1ITBZVcQxroY6nuK1avL3ufmkolSzOSKk
	jqufOyIh5qb4SkCuQ1VFGamNEEjHJMIPUidAZVfnYyFVytXD2r5tThj5b/FFwzdQl8RHMrdt36w
	4=
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr140263137.37.1796508307076;
        Sat, 05 Dec 2026 14:05:07 -0800 (PST)
X-Received: by 2002:a05:6102:5121:b0:7db:10b1:6508 with SMTP id ada2fe7eead31-7db10b17be9mr140220137.37.1796508306453;
        Sat, 05 Dec 2026 14:05:06 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm12998462f8f.45.2026.12.05.14.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:05:05 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org, peng.fan@nxp.com, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, daniel.baluta@nxp.com,
        Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: kernel@pengutronix.de, festevam@gmail.com, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Florin Pavelescu <florin.pavelescu@nxp.com>
Subject: Re: [PATCH v3] clk: imx: pll14xx: Fix potential integer overflow
Date: Sun,  6 Dec 2026 00:04:59 +0200
Message-ID: <179650806958.1763228.5699169277632432327.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261109134032.139050-1-stefan.ghetu@nxp.com>
References: <20261109134032.139050-1-stefan.ghetu@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 2MFDi2FHPhtsTPy_EfbqcMvJfxic7HZ6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX4T6JXL7i3FXd
 hSB8kcCVMyoPZkKkthSrS1PNxCF5XiZnVTH4zdDe2OeL7LmR0WiGgGUAEC1nNbm8xRIXz26gmnt
 LfrGiDehZXPAa45SGUN+z/V3UhvEO98u3Qr4IOrk+X5fhfNmAu3z0DPWLXPwI7KSep+s8vSSV30
 tSua4sr3BamNhCYuFT3RvPm3H0GpABVOBaanqizjAbSfTjeudJGm2g6LyyX/ydbyVAq2guX03P9
 p1ty2Qs9NNBrHp6/h8vMnEXNqJ1N1HU8oZOEanFvzaXrZKw1Vj3FUcgPVWCvO063ZzCIUK1vJBf
 PnPUtA8YosuLImPrcwsrJe7ANPW6aans12wlIrlYjT+repcxuKYyM+hvpMTGz8Nhfg2CMDO/viP
 GeLxFo8/1FkDIqXhMlcusXyxWI3zUzm2UuKcvTaFvZRS9j6e9EPBSFp16gs0sTB7GVe7YA1ywIK
 Fh7J3VTE4A+EcuK3O7w==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b148a93 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bNxPa79DB6-aC-XuIkIA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 2MFDi2FHPhtsTPy_EfbqcMvJfxic7HZ6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX5AlQP7CCiw7t
 pmf6Mi1X7Tcf0vq+1ZaWB/21hXinVQBvyoI6AqflhglNjxwMU4z2V4Aar7wIQYOG3RX6xJuSgdd
 Y+M8CPwRFPpWcjHML3kpicrahHXmKHo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050087
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_140509_264703_23AEE7EA 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 9 Nov 2026 15:40:32 +0200, Stefan Ghetu wrote:
> Cast to u64, so that multiplications and additions will be done
> in 64-bit arithmetic and the possibility of integer overflow is eliminated.
> 
> To silence the Coverity warning.
> 
> 

Applied, thanks!

[1/1] clk: imx: pll14xx: Fix potential integer overflow
      commit: 79114a37ce4751d295d30d04121474fe36f019d7

Best regards,
-- 

Abel


