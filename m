Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25A2606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FBdi/AQd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pr/Pei8Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=; b=FBdi/AQd++YVBD
	nd1uvi7fIF/BD5K1FSuLekRzH+30pD+OjVYEDdowcRMSEnK6CDI6uVYjRFpr8hDBNfzHwqOgxBlt0
	KfURzDI08QxjalrHPK2cueqmjGOZDcmj48Ys8BfwwDyscchjO1zd19311ilYhcwjNq52tl++FRaSC
	X4sE18Tosctig4Pbaqhazd0C1T2uRswijVnjB69QJn5rZ9cnHsVrsydg7MKORXRTMg/GIc0BarSHI
	vaGS+yBXuUvx1LZanVRsytkKtACH0BEpLOMGQqHcAwbzCc/Cx9wwzEPsj9HRFGC/5TkZFTgLDXLgt
	BZ7xCRSeG8isCju8333Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCvd-0000000H97e-1wQi;
	Thu, 17 Dec 2026 14:57:57 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCva-0000000H96m-1dUK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:57:55 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQeMR3463576
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=; b=I0POC1vZbIS0k984
	ehTaNxQaoU2acWiMlFF+JbGllalAz8vu+NeYd1zCw5/YTvsiRqp5U3oQfWu5meOn
	QJxbDG6wwEIsyly5lg94X9wI4F+B9xOY4FFaQh4AXisfFjx49rgRW7j8mcnoGiGh
	HlgIW982mmclv02/jSxBip+SSj0Vq80jgm/AvJzD16x5deKS/sotxygEiUEfYvd1
	stociBVUaYoCui/xUr5fR7L4ygeaekTqqG/DoMP/eftFXV9WTp+guh1MNMT/bMjA
	vnZzNzJLqnwZpgC+Mfk+lyC8w3weuj90cmfDn18EI+vzh19YhAsnequaN1God2vp
	FxYJ2g==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjn80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:57:53 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a18a302385so36404241.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797519473; x=1798124273; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=Pr/Pei8Z1orFKyTuV4PgNTe2t7DcZcpcfys24qrgGXqiLHjtjXcUPf78/QrP7kVRm2
         lwzmqFQhI+OCHce65Fz2kkVKzE1icvukl6xivyjVpnJgiLt/ZUrirwxJKIQ/+A5yEv8u
         8o21lErg22oK14j0pASZO09YJ2VCnSap0Vs27DbMJYqrCFoBoQlgOdsWuRQD5Uq500C1
         qf/jNgAq1kMx1weN2dDzxB5CybirML0o19MBGHrLFVabjFSIONt2od17r8jyRNHYmw4i
         7EZb2afy03KXoaA29wxjLwY21jRLOQiQeUzjuxz/tQ8KDx0OGmhEkBXPZ0MUNwXtptS2
         N2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519473; x=1798124273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=XVULOFAnyWxpDES5SFqzPImbeOGLfy4K38MpVs3bSRjgHRT+K08Q6NKXbpplfcukfN
         FhL12xNMT3RQgAb3SLWFw2qnNn/5hTR3ZaxFpQNWafAEMisbr0y8VoRZndThwYf3aO12
         zRbuUwTCmcqtwFLtmVKkasbB/uZbSBoBrZ9bY+JFuQVT8I0fcNI2CcjLkILBzgkyz7I/
         p0WMbhlwPZEQxB6LaRQGTxfstifCyB19IlGdLM5CvMizPw2lKMPBlwmj2mg9eCgIuC8B
         lqnbyRi8fr2D4KQ1PSWYUVDlukl7WVZbo2CuSFGy6Vimti1Aixr3U4hdZX+b0yBsIrT+
         fjFw==
X-Forwarded-Encrypted: i=1; AL+hErHkCq3dGrLF8/z8zkqd0SUpEx66sn+4kjyBnNmLY3R0I0XpK6swDeVheQ7tjxsJd+oYHnNlmjLjR9GZF4p6mQrU@lists.infradead.org
X-Gm-Message-State: AB4q+uFXxnLB0NeEh/YbV7xxTUjNc50/tuQ5LbeI4OcasJeLtQeltSbv
	43hwtlFPmNcJSAjKoLzoPyx+8wy7fk6UHLKfuwxKBBSeSwVZnjTiqFr5sd4FEkCeTd/7I89N6vE
	ZX/Fz5jOw4W/O1t/vodfjvzxErvm/1THjdP4wWhcix5A4QBomEOEK7qjnOg4CyBTuDOhiIRPHMb
	zv/g==
X-Gm-Gg: AZFdTZfxYdnp//vSP5hWzaljnMq/vke5O4g8iagsKe1+pMiNavYClHej2A/ZDlN5feM
	E2qz0LkKPh17RvI5jmxaTKCrh27SySdbcGuKXKrFMqVaXm7ekP9Ujxd7brXZs/XIkxWOXP9aHHX
	ZucoE9L26EPvsycYr3uNrwyKx8btxLbk381gswkmsvE+Dk+XqRXd/t1J4UczBRJZ44p1Ftj5Ul/
	K7ADOGnxCjAo9dr+Pfsmj06ueNcI5on0jlKy99AwQoGG4Hu9+bBkXq+lZMIe1n9rSfCojOm3TbC
	LJHMTgHWO2jbpJmW3H8Ruzgb+NhLjUP376AdF6BXl0cH4/AZp+JsdwpmcjOnyoLnKVzblryGYXT
	4sSCpCaCInm+kjFr9S4LvcAYJIpTBm+t6Y5yQeWw23vO8Hoz3Q7pAY/61Q47v/jbo5/qNai7hL3
	xoHOyYGg==
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713156137.3.1797519472564;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713126137.3.1797519472025;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2923749a12.17.2026.12.17.06.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:57:51 -0800 (PST)
Message-ID: <eed1da5e-a790-4448-89d0-ff64831c0d81@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:57:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Michal Simek <michal.simek@amd.com>, Doug Anderson <dianders@chromium.org>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        Julius Werner <jwerner@chromium.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>,
        Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Chen-Yu Tsai <wenst@chromium.org>, Will Deacon <will@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org,
        Catalin Marinas <catalin.marinas@arm.com>,
        Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org,
        Saravana Kannan <saravanak@kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        cros-qcom-dts-watchers@chromium.org
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
 <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
 <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
 <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ukVmLPvGlwFdZz6gnT04vJnXWstPjgF-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX90OKZcOVEKsG
 EfndN1yheczWh9jtKAffo04o/PqdzUVmbyKoUPBOHV6ES9M9Z1s461cqESprKXmKauYx8hjfYcr
 VwtTeTDhiJdUcqo9W8jLEfbpXf4UABGTTZrkQtoDGRRf6dUUydkWi7IV6YitE8RPDDg0cSC2x2A
 b2eLf8vxfZXdmikzsgl0bQJse8v0aUViudy14kmVWyL/Yl4O9RDEd813iHUaV3Iwsub0TGwCekx
 yFsmud1h658FhpadAoIJA7zsrGZvy/+m4ldfUT9+xwwSi2ESr7vzhnA19iw6aaMCUVrsh+VUZyX
 CdBvP9IqQ40BMJUmOqK4hz/4/S+BvSE5GshHM2DO3k7ZWSdQViCUOaZIgAf4QNzePl5a4yz9kXQ
 1SbM1Es2fU5ssSTdCImm/LGxg7+O7/ZDyDoedQgGlfGAweBPob9R1A6XDQksPuvl3UT1Sv7rpN1
 LVjDWMj0NSZLu3+YraQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX64MIyvaUExZk
 dzxymU/8bB8TSPwtjGda8sseWin2zCVfo2ueF+LA/YslRlh9+wC+9toI6ciVhs6U+QlQ2nUvYeF
 CLK7BzsShpuMu4P1CCdyf7YCc+L3s/E=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23f871 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=66ue7kCFh25jMv87FVwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: ukVmLPvGlwFdZz6gnT04vJnXWstPjgF-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_065754_546376_94F44655 
X-CRM114-Status: GOOD (  17.10  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 3:55 PM, Michal Simek wrote:
> 
> 
> On 12/14/26 20:34, Doug Anderson wrote:
>> Hi,
>>
>> On Mon, Dec 14, 2026 at 3:13 AM Konrad Dybcio
>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>
>>> On 11/30/26 11:48 PM, Doug Anderson wrote:
>>>> Konrad,
>>>>
>>>> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
>>>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>>>
>>>>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>>>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>>>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>>>>> FIT image to be built with:
>>>>>>
>>>>>>    make \
>>>>>>      FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>>>>      FIT_COMPRESSION=lz4 \
>>>>>>      FIT_FACTOR_DTBS=1 \
>>>>>>      image.fit
>>>>>>
>>>>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>>>>> FIT image matching what downstream ChromeOS build scripts
>>>>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>>>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>>>>> could encode board/SKU matching metadata in configuration match subnodes
>>>>>> rather than combinatorial `compatible` strings), and helps community
>>>>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>>>>
>>>>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>>>>> ---
>>>>>
>>>>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>
>>>> Thanks for the Ack! One thing I just realized is that I messed up and
>>>> totally disregarded Michal's feedback from v1 [1], where he said:
>>>>
>>>>> I would consider in this case to put it to any folder. There are a lot of
>>>>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>>>>> structure.
>>>>
>>>> I don't have a strong opinion either way. Do you? If I put it in a
>>>> sub-folder, do you have an opinion of what you'd like it called?
>>>
>>> I'm not quite sure what's the subfolder supposed to do here - just
>>> hold the ITS file?
>>
>> I think so? Maybe Michal would want to clarify?
> 
> Yes. Just its files. But up2you.

In that case I think it's fine to leave it in qcom/ itself. If some
day we face the problem of them becoming too numerous, we'll just
move them.

Konrad

