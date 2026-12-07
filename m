Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC467606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 10:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m/34BqW3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyVGC0rt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TF0mPPFG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=; b=m/34BqW30v7wRB
	zA6Yywq41dDziVybY9dQXcVoT0s3teLTgTFD9jxkiGMsF5a3eoKVdHI4dIB8U29VU9apNAWIrH5Qh
	uV/Vtg7BOYmFafCrslsQBghZolcg8Y+etsz8GvUN22qwwtS7INJG2okBzxmNfDAX23wL5gRFV7K1G
	xLUgqhaF7D6+S7eLc4NO9ObyqP2Q8X1VgQ7OjE0dUku+4gPr3elDELFJ+dFGauCyDaq2+cpNytXbD
	fM9JqkLHV2UUvs3S6xpCjDtK6/hQCIPlQ82enoPiXSnMksjBUdvp0XlDj7lg+NaIoEQDNUgwbVDwr
	oBXLYMyd+tATgCcmQ8Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVnv-00000005DNo-3IlA;
	Mon, 07 Dec 2026 10:18:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVnt-00000005DKx-1KKY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 10:18:43 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B79b5GO2764907
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 10:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=; b=YyVGC0rtBxi40uVh
	g47GDLuvVt/MBDaJ9DTQsnySK7/ZS1YYFH3gxKeYCFb8RkJeslvQ7C2EkI49VHU2
	mu1DqW3h3e6itbSR+mEbRBNI+56fBaQJbgbvsJAHFQfgLdCbh7x0RdibjNF5GcgF
	NpxXXNsZv/YOh9iYQheyRZAAcb3gYkT3gGEnX7GcUAyKpET2tcMlwrD1wLTcP3QL
	wmaP8Zxp/WUVpSrPVrPPKzUVprh0RPcosBMpVku9HThgRHxPTLowYxIFYLWuQ4j9
	r0jBbKI9hXS2G+QPFNNoCcHbyAH8hDkwxz8GtOwsF+aKUAwG1aqGoUTHM6BMqLVA
	7lPa7A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau84nx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:18:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961511b61so513953585a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 02:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638719; x=1797243519; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
        b=TF0mPPFGkJTzEsGTEcFbtFT42jh6uj/80S8EIqWGyFjcTuMOkv4IVWrwNKte2MY77o
         fuArN+YLnKap0qZInXBmLWWC8bI7hoUyX8jMFfScRU7FQRny8ywsuwUtfV/eyTCTwqWQ
         NAnuTsXaJiGeRerEoviiokjcFHups1jcZVh67w2RLzzjPk6WkXDqvRewHahITg72SScQ
         gA1x775TscWFWhXT6Cx+AepG6LDyPcTOe7wkdeFCaZoJryOiauOWn+zeWLz/uX9xRS/A
         ZJp9u1fyurQTCSZ0ftarJkH5oKfbVesU+4yieJhilmROoN3BE3QUAPYfGyDOhqoAxCuX
         ZUEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638719; x=1797243519;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jfi2g6kGZZpHRe+Nkuq0dlF7pXQ8GMdkraYbG6ZQrv4=;
        b=NNEtUkn5CUqobGfnfGrKJXvv9D5/YrxhfI0O36AwZ9P35MmLe29LPFaT+oirSAL+03
         +FWglpUaNyyNbf4ajEhH24oKamkdQAhbgStRp1Vq7j5uAiC3FdK/eX3kC9PmXi9evdYu
         iaxObUs845/zhGV+Nhp7v2d0oMYKiobhSnMruX6A+vubIjQYfyxmuOqtUF/7sbxsvnLC
         1rUaLDbUJ2vYhaz4fhWxN27saACHGbeuhD6FrF0dqmRFlHzPoWd+Ha1rn0qGUBQHDqzC
         vMZHOHzK2a5cLKKVk/kbFiq+0lvlanAdTQ7WnOMgaysMdqbNA2/ZIwvjXrQg4NAF3Eex
         Qj2w==
X-Forwarded-Encrypted: i=1; AL+hErH/2j97rEGSKT6PxaavWcW+hQ53VnUq7NMAXYsInpVojzSuHWctjjvNXGYTFOArZ+gjtI8nukW16cFOD5PMsrsJ@lists.infradead.org
X-Gm-Message-State: APuU4Z/CgqQDi+f6IQ0QBWoRAKedlXpIGlX5/BoS5ixJ9CIZ2sTQWiQm
	5N/YOM0tlClGTntKUO1+PMm7IaTqEmmd5EJByu7GDfqhyhU7EW7Tf7jEfyKFy0vbBp2pTojeMX/
	xwUJW8X5I0+CANoa3izqML8hYLEg18OCtvDaIYvJV9nUUijPHZzMyqkofUkG3bPZWkUneepVT1s
	dPDw==
X-Gm-Gg: AZFdTZePvjm96hOjkvIQtfmH7xbajRpMdshqz0j5pnFjopCVfiJkconPzqEsaltg0pK
	u5qNggawsJlitObWGInR1ER4PHQ75H89DXiJ/3Sd3YBAoCSbvg/gDA8en02igld0kvKKyebhlWG
	Cb4pPZjA3clhcEzoDkxCsz1+7yOeyT3Q/cYIoyhRE+msQrG63hBuzg3DW29S+RfdG1w7BaKD3t2
	Nz1D/5YjTLnIt1Y/8oFUftWHT6y4yF1O9dmVOHjqgg+vzzEVrpTP7eV1jWjpFyut1bmOPxlAm5N
	SMyRq7bK2MpV5hrrWgk23NgtYSS+zE3PpOCg1lyqU9btZ8WT9yV0k38Watj+CBNKnargi9VWNsM
	yebpk5lyjw5VEepA34Kr+B6nLkltqiDrwwtoGf34W75kvsi0VLQNEz9xMoh47oILJcxhzJYQ4nT
	M77scNXw7CPwdbAq4sC0f2VN5dXgUU2FGRj9qnwaW0S32tmO92/gtuYmuXc3pZWQ==
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr1523229085a.45.1796638719542;
        Mon, 07 Dec 2026 02:18:39 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr1523226585a.45.1796638719123;
        Mon, 07 Dec 2026 02:18:39 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm263304645e9.0.2026.12.07.02.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:18:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Cunhao Lu <1579567540@qq.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
Date: Mon,  7 Dec 2026 11:18:36 +0100
Message-ID: <179663871345.34589.5703432060919868148.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
References: <20261203-add-board-ok3572-c-gpio-v2-1-8198accf4fe8@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX3OKR5lzOybT6
 wXAIxJWqXTOqUnvPP6LFXmNMkHQWIIstshXXr6h7tMik8NOPa3FzxneTBNp8jgAURZV7Tq8xyij
 7SbkdEYahnvyHAcCv+XQe8K3xF+iWfs=
X-Proofpoint-ORIG-GUID: kUdTJdYuQnFreBYGgCnXi7q6qHyg3iHl
X-Proofpoint-GUID: kUdTJdYuQnFreBYGgCnXi7q6qHyg3iHl
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b168800 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=niySDSfwo0SJVJIX-o8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXzl6pVBu/etO1
 F3X2AKITH5/SHZssbhREwW2mwHMBtsseqn/iL5fjJWvDfQyhou8/dfIV9Q5YKFblM4Mf5W4WQMD
 uNQql84ujhe38vWe1KbhKGth7jOJAkwimFnLKgmvsV6VmoyWE8lSXEU2RTgYQbLaJ2evFnWwGst
 nCaw3A9jH4V4vI4kaKKHlbIDpCpALhKz+bnMJst+azTMtLvUwZwtUoV1oEf7WkfTO4icja1dZYI
 MC9H981tXll2iW8pCGbalEER0GiIHry3SAcLfhUf5gMLtgZfxdaUmGVlMb4ezJ+yw4izszxg+uK
 Btoc73A2WhCNYJFIfoQt7f3di7fIUlh5BOODQVSKLQaptF6M+1i0DCo6DtO/WVtEGjNvf2MzNBg
 XNPzVfbObUVb3Lg0t5wCc4xtDCmgTsfxYzFeZ4Y+hFycOI/BKKgef/c7xH3UO8EOxWFRy6HSNSq
 SAbh1Run5i6OKBHqFIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_021841_475825_BDAC0905 
X-CRM114-Status: GOOD (  11.00  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 10:32:48 +0800, Cunhao Lu wrote:
> RK3572 GPIO banks have four parent interrupts and a separate debounce
> clock.
> 
> 

Applied, thanks!

[1/1] dt-bindings: gpio: rockchip: Add RK3572 GPIO banks
      https://git.kernel.org/brgl/c/65a35454e527d065579a56dea1dc625a1916fd9a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

