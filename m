Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093D4606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GveyHovu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IB8SfMW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dyUMv2Lv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=; b=GveyHovuA6WMlD
	Jh8XDixzfZutBuRs8b5aqtepOjdSFsX7XlGSmobTyvXtkGZ0OcN0V9Dqcb2BHwxM9Kr5I2bnLo9Wb
	81mDe+4sX4iXzTbJL8j9woz7z7Z1yQab0gR7uQ5I0zhBoAbr4by+VaPnZVpvDkVjZ12Ga0Dbc7qPU
	UOXIIRq53MSgs9iCpUBkICU/gIepyjLfA9xAHhobX05eaEBrYwX/xxI20VriZ2kbIQtM2qKSjHfw+
	CHUtSGm2V/w3h5tjiEg1Izx/xF6fGVXt6z1T97ND6jmkrcqP1bjkyuxup9e6Ph4Ns3fk338Vh7/K1
	b+cP3f7JRvmHpPMf8C6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNCr-00000007ooK-2vP1;
	Tue, 01 Dec 2026 12:43:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNCe-00000007okm-3GxY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:43:36 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAh41722806
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 12:43:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=; b=IB8SfMW4gIROyceP
	1V4KIQJKrp0fDLlXkfxSeTDOtx0Rv3W4Jh89/UovXXZVD9y/5Rrmtzz39aqcrJot
	QmRPfN8oGqGywX/v/KUpwDitehdbxD8t2SHHniORvbxKpRnaDld9w5eUsW8dCfh6
	bZk+bbTCIceV/lbiUnp2NY9l3wM3sPOJdoDBrp9BjlWxucNop9MASImIgnx/mIve
	WyRsao74y7yK7sEIDx0bKeVey+7E8ieKvv0fjPKIyzc4zCEhbrC2kVUJccVVXU6V
	++ybKNv9QiHSIR9W85m+cCJ5BA3cU9EyLgLSnnt9/RdcDFE47gJK0VeyZtg7HI9o
	N7lYUw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhexe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:43:24 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ec12d9e6so376396137.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 04:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129003; x=1796733803; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=dyUMv2LvfASEJ/xdYQVv374XdwdlI9NgsrH8zJHinW8Csfaiym7ncKCrQxWzA4UM0+
         YJX6Kka3cbT+/w0Kq5cR1BEDjAHwNb/BYMLqECoCxTICLF0G7w7drL47ad1ATACZOtKF
         8Ddp/Yq6Bw3vBuQqClttCQAy6UzpAvXb8Qw0iK8qwrDYWq5EbTCZYgKXZqtF7c/NkdpL
         PZQ/2YjHkQq2orO4Nf8/WGfVddSTeyYI2pQV67elmND6ObGJlJVguUpFt5OtrkuZkIUi
         /zAf4NaIoh9YD03eO5fSFz6oQHIImU0OV3F9Upe0e/mZ6DIVjEa4Bo5sUUOEGo6+YEL+
         +pvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129003; x=1796733803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=H0Frbrfu8EE6snveRVdFJkaNWlO8elKoEEKeR7/0/RnVxP5q/N7332tBaD3arZEzcu
         Qhxf7AdYUBRZd59cQsWxW9glw7Vp+q3lHmyRelOEgpkfF6dTsXwGwuudwVCJPslCXIk5
         DipRRADYHRFuIpi0D57vEkYKPZ9BYsBTIr25Gis3bahvYnQPgqK02uEVafOK5ckzPStQ
         iAoYS6EfJinw61jm+zKHs6o5HvyMmcVX/ofLtyPtvea266MccA7x2hDwN5FGY1heRkcP
         PK0arGSd6MToGKXimktEnlOtdPF84HM+IbvA2sdP4iyA/+mwepeYTzpTznb3wfD5w3mx
         bTSg==
X-Forwarded-Encrypted: i=1; AL+hErG3AdVZm9lIH7cVJ7Omw2UTRUDRNerrtf6yv3lhYbY3mDSm+hxIuYYpIG+jPdr7hoPlpsoCcllaLosCyFlfscCK@lists.infradead.org
X-Gm-Message-State: APuU4Z8xyyg83C3aADyxTTgUVDtZSiCxalrlosbRR2zX1sFMyT5drM9+
	0AlxIJ9iBbWc3+Ahq9t7v1jxRqvys7o8x+7NkQdkrany1cyuPCRJ/H1RAUXzgsZxQndUrTqlvmN
	2DGApkEp3ia7OYWdqiggDOou5uOgieKTSE6z19aREwLSQqhKJSPEAvlEgmAPDYOCl0hyk8wi2O0
	Vy1g==
X-Gm-Gg: AZFdTZecc9nWjCOTIxpILyq2i7lyrIrOv353hcXXpGOHa49oSfVW6iGktI75c33CJ7A
	eTiKWby7FCEteOQsOZgkLYazFulv3oCRZtJ3HqgVAWmgYY0zDrJ1Xm5ZknPXeZJo1UUhJmZSm7D
	9UigNw2kZOzHfh7ed1vtoQheQpRLudTxoql2DaG8ZMhBtV3gbXXOauqu9wCkxZgUIt+6kHWtzYT
	pfQ8fSpXxU6ETbd9KcZx3wC8eTCVEaxClQ8cGWVYCbv9PW8jf+jgeX5BQ+1v+i074ctkDwvre7F
	whWLoybJFy+iOkNUhNv976no8eDNNOviwo9Lbxw/0hKZCX7iV5c9PDtHunZgm1qTq0o/Ck8ZzJc
	Ak368p35E/c9fm3ZOUYmWm02IcfcdG9tApK4k8Gj2+O2iCUcr+AmbRtWMceJ3xtPVMYEMuw==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100444e0c.5.1796129003229;
        Tue, 01 Dec 2026 04:43:23 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100410e0c.5.1796129002797;
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9395sm602135866b.17.2026.12.01.04.43.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Message-ID: <1e46938e-a3f6-4708-a74e-3865e53f2276@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:43:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] arm64: dts: qcom: eliza-evk: Add DLC0697 DSI0 overlay
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: LMn21X4eHyuYldfTakFRbq5XEgZnW0ZB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzCO/klNYSfKu
 81p1mqnHxDdn68KESOqrB4wYVa0Y8mzVzyjPrPZXXMbdO6zWY/YPCpZJVSkedGqF3t4L5xfo7Q8
 SSTRMaIebTLlLvXTfa6/4WutNc7a4Y/hrH1TBouFWkoe3rSzlOSoA3by99rxbZCbFY6RQvd/o22
 DcD3Zv5I/uBIAYNCSBdUVbnc8muP3H4HoA3Y0Q15WnoSznuvb7XXLCJPAFY4SchoFRQ8//nHj3w
 fT/vwTrDoxC7MVNaJmbp9hHCPDeeYi+cT/R/ysgNmOhR4SojabXT0fOoJz5O6VYzY95wTyFPVt/
 xjG231/fQ28nVweSPpkpTT9HUvb0ZU3okypWbOfNbJqMAIrbKIZsNQOYGY1yI2F+ijvl9x1r4/b
 GTk6p9uOBZ7gw9TRyYw1W2j96aN0vP5935D4RvhTGrG1e8DxWL6o6UZk/SANOByVFzYb8nR60cS
 99FeVy7dK0QaGElbchA==
X-Proofpoint-ORIG-GUID: LMn21X4eHyuYldfTakFRbq5XEgZnW0ZB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1DPbBveXj3eH
 ndRNkraXhX8wlheNkoYzBh3+XN6lL1ZP+wmhsfjq6rsB8eOdLPCJhWEWYSpfAexA3MI6UozcrWQ
 CLW96Un94V+dIItLR4uHATBRLNtWsZ8=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec0ec cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=LTjeLOiVVxEq4A0mtWYA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_044327_227237_83598D8B 
X-CRM114-Status: GOOD (  12.98  )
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

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the DLC0697 panel on
> the DSI0 B2B connector.
> 
> The overlay disables the default HDMI bridge path and connects DSI0 to the
> DLC panel. It also describes the panel reset, TE and backlight GPIOs and
> uses the display bias and VDDIO supplies provided by the base board.
> 
> The DLC0697 DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Valid sashiko comments

https://sashiko.dev/#/patchset/20261127-eliza_disp_all-v1-0-a18be7f65fd4%40oss.qualcomm.com

Konrad

