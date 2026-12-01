Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCC6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ufOH6zNU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGRGC3Ok;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4YPI/7R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=; b=ufOH6zNUs2l79U
	uMMknzWPII0fXHimR6X60iN4UdsAX84pgH/O/OxIHIV+gKCRwZIxrSmjs8jCECxNv0aymY7+NHc/4
	g+A9AyRF2h0gankqZSz2fW6IxXU0w50UIE4DKICOCKgCLroeEKVyHgKNj5Z1VDhqlUq3sN9jrXWFo
	SwYUA1If3cVQKwbHajPnbDIHrG5b64i+hLzfb09TqVDrSBHUpsZqaRJtE4wfyJIPh+DbKYZ1x60lb
	Xwq3zpjvB3oIbfLMjqVYjy0VmFX49oJ9IHpv+luYVRA8EqXxmiGwRbiMtpasY4bLu6l5dhDHOdx7t
	y4RX2hZJJMNyPfDQLHBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJNu-000000073if-2W0P;
	Tue, 01 Dec 2026 08:38:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJNr-000000073i0-1vqy
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:38:44 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LicK3573923
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 08:38:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=; b=hGRGC3OkI6jaG5KT
	/jWIXuowvY5OkB4ifLmhODhLOw2S5c7Vpaos/bf+O496+qoMCjfuLclLxy80ajgg
	FshD4nF3WvVP4xXN4IRV2ymQIpSq0sw9nm7nGCXmtjWW4U+qKJzYDGa509hw7/sQ
	4M057Z5QoXf33UujhIr3JySU3SZifDgacWA1fN7SfxSg0UjhoxSRbew4wrJNHRQV
	bk3avdNOH7MH9LGqHzizYHGwuwD7Nk3pDeST8Q29apnkXGBroYR7SKdA0qGmR9HI
	41pRRgZ9f/2CLKZxMF/9nLzsQCRnyXgRaMUfK1y4DPrXv07bDjYn9PGxd2roSQ6u
	YOP/Pg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng02p0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 08:38:42 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211275acf5so5211376d6.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114322; x=1796719122; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=h4YPI/7RYcTWJmJn+ZOOiq1Le2UWz3gVnmjcf8A291t0Zt693p5cnmQmprspeeGA3J
         Db8uCt9qRgYLUhfPoFHBqS5pc+5KspMB++ktoDMByvA60H7pds3w1MosjI+B4GpQ2Mrf
         NbR/hDgAaEaWfz8qP3aA120JrMD7rNt+cKVb7oJK64cpYh+G9bWUdmlw24DpFkLlrec6
         A2mYzXBkJkgtUahR9jhdI8jr7j5omR9hxTbD2hLjtCoBZgSbvka6j1KdvyWVmavfx+9Y
         2mY9qNfoww2iThgaQj49rIDm2AOLbPT0ZTl2YHTo2zyLmVOd80q9j+k3eQhAvKcDJRvy
         4znw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114322; x=1796719122;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=sryA4x4sg0wD68rB9HHB/pHRSgrrTmt4W5oKKbLCrsPkqyt7tli+x3mCFhA/T4zOfW
         YA9s0VPTpwNVkVWyvhXBgbauO60kpd6tzKN5x7A1FbHkIrbcs1fuFvyrfdjQqUGljJFG
         JURKz9yDnjr/ymg5P4IFbQ2w7NCJe5yOhNXPeaKocVMoni3qrEI1sLMQcX04et8va+JL
         JjRnuGtybpcbe36nG6vAGdc8ddH7nRo78B9TugUmFf5c1odejpwZ758XZLN6xzbsfRP8
         SlGyE9lzENstsh8o20eIhVFw5hXg2qbsI3tftpONa8Uq71XWtGytob7JFDrhn4laymAH
         zpvQ==
X-Forwarded-Encrypted: i=1; AL+hErE6OLK6GsvzGQeOVPpXGss63H8WJu1QreSsX5wiUqXyXn0GAY7CH+CW3wK9de1jSeRuoIKNz9MtDBJaSmusTToq@lists.infradead.org
X-Gm-Message-State: APuU4Z/dfolVNsb1AC1Kj/2p/T0lxW1UMIzVcNkUGdIgFCgr7EGmL4KU
	Pw9g2Wtz3l2puRO5UU6qw6TfRV00ro1Qn9H/WjtGc+K76pxSx58PfLQif9hxTvnDJYX5lbQCMF0
	FfezJzYFh0bUZnSr/GsgS+KGGjduWKGvwpqVWRVpMFIj4dItxuiXfL4W9h50XXz/tS5d5j4WLXW
	mSb0tLt5pQCQ==
X-Gm-Gg: AZFdTZezvzy8oiroYgawLErqMturky8BbJRBlripubXZttAs1wFI52KG678MdfQnYSU
	2hhUdryPGkBoGT02RZpkJiWcwRC9CEXY98uJcHpH9fRYssl6kmwQ3HkoiALwgV2EVU53jHmZXOX
	oZ8Up5rWQtuejyJRg4am9YESI6bJI3bycFpsmHYb+Gwsuf7tzwVuYfSndx49pkLNLmHhA+UJXAp
	DVBLjkwm5XXac5Dh35hB2rTaaODgwdgsyt11UIvgEG3mpk8xwh6wt0zfWhoyI6Li9/AuD535RXI
	z38Tk1tkWwKXmZeXr4zmZamKV2f4SCEDyQ8C6iQCAlK2hg6xD5nxwzCyrMtlaW22u1bUlQC7AEC
	/R36Jh5pK/dUFQxfifTdSVfV9f8/klaKuk9LAoYsfs+0aHZahiqeYGPjE4P75UFS7Q2tVHg==
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820896186d6.2.1796114321986;
        Tue, 01 Dec 2026 00:38:41 -0800 (PST)
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820895746d6.2.1796114321445;
        Tue, 01 Dec 2026 00:38:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1231078366b.35.2026.12.01.00.38.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:38:38 -0800 (PST)
Message-ID: <02068948-17b4-4e1d-9ed5-fb29ac311604@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:38:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub
 port numbers
To: Chen-Yu Tsai <wenst@chromium.org>, Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        stable@vger.kernel.org
References: <20261130113021.611298-1-wenst@chromium.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130113021.611298-1-wenst@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Cxnxv48Qjlcnm0W4GvBq5XYBokTsS51j
X-Proofpoint-GUID: Cxnxv48Qjlcnm0W4GvBq5XYBokTsS51j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX1UxMWbrJ079G
 G6jwEy6BYOBQLY14hKhLvihhE6zOd8F1CFsO/2pTXN4wDp4QnkiB588zzOY6OAiwTy26FGjQq8x
 9Vd2WNpMq1bLN4tRI7fT8gMoEBohD9wilW1Nvp1gR4M0EfrGUeNAHZsAh0h9i1ualmB3VY6k7q9
 vRcXhUdrNImHvLC1+0/qBE7XWepoks1B+Lm5G2Vgqx1UTHdHtAs4zMgaQnyy3mG1WxJlKik0rUf
 wBRvk2BYQftShcKpwEp4/aikyBbb0hFW4xQut9Wlzi3AbWRnIASENBywum/mvBIYjpcXMN41DP7
 tL4M/e9d94McYZb61mXvM5PcdZGA7kj/ZyOCfz3SiKBW9IoSAFEe9cJmh58lQvY328EsbqodvHZ
 Pzk02gE/yFIgqHLyxqW2UTNCm4lt3Ws1KulmrfhpCR4lDf7xtUxyocPjOA0Fx/hVUNkjmC/6dtr
 nJ8Rs/GpnlLzucfDHgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX/FX5zgBd2RZP
 xiOPS4JBjE9y01Qz11ssm6yqB+wauIjeimqS8XNXZ55BWorWYscIO8uAe7vK5iPpzS+516S17La
 WJtxvaBbBIzlWJNZNH3AY6uigg+YJ94=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e8792 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=DcLTWjWQx9K5Cgq2sV4A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003843_507080_1905DBB9 
X-CRM114-Status: GOOD (  11.95  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 12:30 PM, Chen-Yu Tsai wrote:
> Per the USB device DT binding (usb-device.yaml), the reg property of a
> child node under a USB host controller specifies the host-controller
> port number to which the device is attached. On an xHCI controller,
> ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
> protocols.

Thanks!

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

