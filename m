Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0077606A696
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=37MH1SCO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9ekvbnx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NWW71++S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=; b=37MH1SCOZ69HRt
	n9j2jswteVPKqsSo9cYb9w3brEkq2eob5KwoHekVVyiGxhz7UzUDXavzFn1TZDpIWbfPCjOLbG4ni
	lpVsbLnrX6oipC97qv/FXU5dP5uDs1FU9y22GCPQQXiipMyJpb05T9oIo6JypaEALFMTP2X2IUyKo
	79jNrGUEJW8ijhKtQrwR1mFfNYwxY17+my8+6OBdmWTurOZyEsVMSw/4C9smXH30LX5ihQtiokAkT
	hU9MFzldzWeL5iUOblUH9BadtKAKyk3980Zk0AhB40o0WrKmRKsN81TsczZ/I/aNQyYheuI0xSv2C
	JEDfk8K4ryhOD51oXlYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAT-00000005gZJ-42iE;
	Mon, 07 Dec 2026 12:50:09 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAR-00000005gX3-2XYN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:50:08 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQAlq4162314
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 12:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=; b=C9ekvbnx9WW9aXdS
	zrh9/ylDlUzuOW23+Su0TR+OaQoCW7Op/2bAG2F5t/VEBD0iqkDlhvXnfoYYenNr
	RfDx2M/R92hBI+18Rvr5VAWzgS0asxrN5M67CsRqU4WMDpHM08m7At99wCsjGcTn
	21Nu/7w1mkGSPtb1FRgn26cytojVatAHlYgR2DMMiU2cM6RWrDLJv06DVf8j0PaZ
	zCO8lFtdNmV/kjfcWqn/lZZ9AttGLTOuBSX0EaEtDAMNaOxOhV6KYHJrE1TDyvS9
	XfSktH+itYAq0kBagwEmQuO0rd5mPw0aAtBNArFsBc8YDEVqEgRp2zlF9NafpKtH
	mzL6kA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0pkh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:50:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso5665451cf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647806; x=1797252606; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=NWW71++S4YWFX4d2E8+7WtMCunBidAg16S8L8a+vZp4w/6dI6tmWNG00PS6lmJLRWa
         8LwXtl/rT0iVsFM7V+ba17qRZXYVXJGMkzRDORmEMXTpN7tvjLF6JokASY2t+tHLAnfY
         WJVFDiP+4qH3REGBrF53a2AcUpAH79c9BF7G5Wlx87uOftHpWpU6j3fGi2GZDrp5aAlS
         9xtDStwVBT0MMbyBL4ojX0CdVVrR67FfhVqJwrkKLYAQr57MqrohRUH2AWPG83+wiVXv
         IdqYYGqNDoALZHguNQsntODu2Mcyp25QRxfOSlxUeRvFHA5LMvNTsMPCj/iNkZxOJL9T
         4P+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647806; x=1797252606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=IYZ+2RqiKAkjsKuGcNOTWt0IhiJ6gRS5yp+u00Ncwd25fi68sh14VpSDfebnbl8F1N
         w8f6jfmV0Py/Wj/33ZtIoxURLBcS2zKL1tEIPpVu3U8IcoxCtGqswp5YnltfOus2B0tN
         jsBU/XsMPM/FmyxcVH8qMHSN06ZFNEaSd16d8yyA2XLjtIT/laXIb30ayn2sFEnp89w+
         e0mtppMURI0l7VYB4M5eESyq6UuF3RPVmwqbxyelAVXAqM3HFXZ28KHQ3fIlugdxQUdu
         UEu313MFDym0TIpT3J1V96qphr5nb44Xm2yFaq7y6D5aSPfiiBr4nVeYBpEQmpYMCtU8
         ADDg==
X-Forwarded-Encrypted: i=1; AL+hErGG7nKehCRotMl9TI9BqwMD47us5LxxIIz+5R1J4qM8NFUyzNCpv2SZ4h3w4R2IYp4jYrfqpMxcnpzZUT+0TvuN@lists.infradead.org
X-Gm-Message-State: APuU4Z+tCNB6Lbtcxo7oYW1A7SEoB0Fi7hyp8BHhkKeZuFdZp+jWuU8N
	Nhez7ioOmfsGELwbWAEPGb3iopTjqSwm1QVGvsU3+uDnbPvCTiEs9wu+mPFFncrVLf6Ga+r1EFm
	csIiyi1qZBVJJ3v0iy+YnhQQoZRWBz2s5u2FMXLBsXXgOUarKVYDe48fvHbbak1psT3mzU0YQMq
	NnSQ==
X-Gm-Gg: AZFdTZdHMEzLhHS9jJ3M9qpbtKWGXOx3UB/+QW1+WwbW8gNiBhqNbaxY9ENVrYz8abZ
	q5KprHKttauOwSs9pPKBqO58PPevKkdNndBwG0cNkarUIBecqAwSKif0gli+z1PLwtPEaBjk+Rn
	M+mDc1g5K/S0up6K3aRkmAyQZOzUqlSRxoVeeBxUIqh66xweKDRyt5rlV+4O8vhropAOSkDA4/O
	Mlpd1iXPqpl0T7janQxDdpzNq0Ft9ZB7bo734tPLehDx9ENsmh5er35XzalnRzsYZyiy/Ewjdlg
	p027XgE+MiKj8D+CGBn7z+9raW3ZgTJuilNCFyphO3kLuKzp8KMEd3RqNMvvJf+GoMkWaeW7NNM
	bgW3+vhjZSrodU9/wD+/m/z6ihr9gzCdMUeYuKqNpYfo0qVK/rKWZ1PeHZi8etpPwmSH86A==
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123149071cf.0.1796647805563;
        Mon, 07 Dec 2026 04:50:05 -0800 (PST)
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123148221cf.0.1796647804819;
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.50.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Message-ID: <c72ff4f0-89bc-49fe-901c-ce9748120234@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:50:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v28 08/10] arm64: dts: qcom: Add psci reboot-modes for
 lemans boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX3crC5um1xJoA
 kUOk1hf0JLt5DP6ySnMpDLn4gcbmFsCKlXIWlPQRSaTYqnEXg5Hkx8PIbOPt7kLaVqnU6vmWbg4
 OEOHp5DvBHvXI4yz1prF9GSrVSS2L5Y=
X-Proofpoint-GUID: G2ktLczlgI0uvpEGvHn4cc9HqoKT3bQ-
X-Proofpoint-ORIG-GUID: G2ktLczlgI0uvpEGvHn4cc9HqoKT3bQ-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX6NhnADEIcu5P
 2Sna0cOJesfULrUCrZTEE8m0qd0pkxUehM+5EivxS3vyNdGgVKHXYeClGHk5l/cUbc8eZeB422H
 hqk6Weo6GPkRw4km8x0sKftKt10/A0iAmNnl9aJXIaCyYkDSlBaseADCVY98Ky9soxdLoUOBBTT
 LmocNakchFhUWedFDWNCgMOdbf26ONGDnexXiozONK1qume9rvf4Vcpoeg9mmqd3vii5OmgOp8K
 v1nlyYZ/wkJtoluio47CsY/UQUdKAB45h1EZi5hx4yieK68+Rq1OIJzKizyTMFZvExLYAdv9CAe
 xdIW+or2ZGt3NJH9KWMYd+9FxXOEVTHMYzuOn0d90jQHgV3Api11R1aul/PIlNm/MhFRUvhsYsw
 WaeaqeiK1Wk26qStz50Jv1goxu5hdDactQ+AqKY7PPnTMVsxVscYlgB7JdamBDkGpe/ncv/s7JI
 50y3r4U6B1S9OQrpL6Q==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16ab7e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_045007_773008_06A30AD7 
X-CRM114-Status: GOOD (  14.66  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for lemans-evk and
> lemans-ride-common(sa8775p-ride, sa8775p-ride-r3, qcs9100-ride,
> qcs9100-ride-r3) for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

