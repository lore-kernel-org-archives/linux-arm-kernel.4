Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9662606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nhAkCQdY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kp9VZ8Ha;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E8bNefTM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=; b=nhAkCQdYZYZTYP
	m5mtjc/8TrqROQBP1ggGWu04eadHrqi1LpPWXp8rM3dQTJFk0lMni6THJGKXivScEUlHhB8GT85tu
	vT3VetAExbRzxr0oxq9DYEV43c4dNkA2smN4w/i4g1I35+nCuBy9bK//qh2mm/6v+5lB4TEYfPdmP
	rBPIR01szaXO9PYdP6lIHJ77+JWhssnXct5ZTKdJDrnQHaRat/7sLI1sxSKCuQjFQljNtSO7CiWM7
	5I3GBX8DaR8eBYMgusw1az2ONrRoViyDWxHECuvQWlQkNXkfks1I6ZVJaMC9/N46RpR2oIpBdFZea
	FNx1ikEFpjVdMm9ytoXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd400-00000007Ipn-2Otv;
	Mon, 14 Dec 2026 11:13:44 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3zx-00000007IpL-3xgS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:13:43 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEB3eNI1047370
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:13:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=; b=kp9VZ8HabGxDZRuS
	CJ6kwK5YIZwTwAcnpSt6ToZeJ8B1MynaSX1wOgPpHbmbZPLZrl1tyHNE0ZP+hyBU
	sJ5tF7pEpv28pvr/6zbVITl+0dOJX/G6EiukmmQykyWo4eZncKs7eoCo3qysAWpk
	DtXDQhmf+2svW/Z3XfBxGybz39TojfGxnYFpkrzWmR3qsPWw8d0ktYzI802z7Rhr
	mWO6hOmCCxY8P86UmDFCs/ahDtTUsc+tUw0B1VGLn3eCZo2tdiPwL+rkGm9djOLS
	wKoYPNMLPaljC7uBBtNH6600EHd9swzH8UKagHyQ80LuBvLsM2C8X5sWZy+WxhKo
	Zv95RA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr1h1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:13:41 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc2c798d76so141945137.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246820; x=1797851620; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
        b=E8bNefTMSTsmsLUuBs+Q4+I+nRhI7vtt4ypVHkMiU0dYg/7/y7ZNduYn+YWn2wHVZf
         ZB04b6NNpz8kZGRVBHtC4VBkxEzFyqH8FnyrrP3LBZgogvSmWkBusiMaZK4LITLbLeKH
         Jci0CkXMYsvcQzc7r169uYGYHtQC2jHuGsv8IItJ2wufhQGIwkxlxLpEXdYn9T1WWw14
         /tuqA8FVRJcZnikePI4PKpnNDefsFkJ64tmAKpFuFVkiECPC6n1+X/w1udp+2oejWuu5
         qlgagnEE+cIypEX/AlJ2Pzq4Pt+JD7Uc+BF8AaArD4IvYXzwNwpSU3k8X06UCGNOypHu
         ybOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246820; x=1797851620;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
        b=ZodfoqEPhXzyMAWSdUBV8Q9sbph3hoSHlhwMP5xfxVQc94l9y+iccSVVL1ufKQ8RHV
         cMjdWrtQgUuziMtsUf+uViPaqfqOenS/cjj3jLUXEwJnu/slfc5Z4KuYzY6aS8AcRlB4
         36ZXvdb3mo9klgIXW1SnNKrmSLbDWKa/gLCA5na8v0r4VjUmsvEXe2Nsv9O7hfh+DX8I
         XUBKu+oxrHdI239Cwb+QhuZpwHZEDtUiOfEovbyUO/RdlSYQ92vduu6qa2Frh/QJxyLR
         F31bcfIyrYOEbXQnJwRdBPo4nSOqtxtUpKtCps48Uc6ob+CR9oOSlwp4tQYMkpJ2Zto8
         QaNQ==
X-Forwarded-Encrypted: i=1; AL+hErEOsdwD9epfr5htpQdJAwi4xcQ51wghabgTVFF2T7HPR8ezxEqnbVmP0yP/ZNCKVr64JsXMEZA/BvLL4di5oDs8@lists.infradead.org
X-Gm-Message-State: AB4q+uEV+bVCv7PVM+lj9O4vjVn4kG53Tl4AZ41LnLUZfkYxtwccPKjD
	51S8oRbXnKx0o+AG9G7mlVlVAhhxpOynwZcxLsYiRlypzRrWL9OJ+3MBdfQ8z1UGxwwqDzgeAmq
	z40M2vIGGBv1sxMSNLbzVjDmzNzUwp5VZWWqVGhLW6sXD/BXTIyvAOAxKoJ3/hio/P5csPTmz6x
	LylA==
X-Gm-Gg: AZFdTZfzGKLIOXJM9MJypjkE3queMRuJk2usAi6OLcOrldLv4NPYw7UzFUk7jTueDum
	Nx3dYv/sD2Q7n0lqdVWZ9ydpkTLXi/wMcIiL6fQH+LRZQjq6O48FExGjzhu+ZRJxM5VauZeJuHw
	AkxyXSrRKEkPbLJ/ImM2rqBCn4CJcSBi/M5jmdi2qCRtF0kJDg1RLD7m2FpfPGtz+AkvSLv9oFy
	ZX4f59TixJwaBWrnKDwPQrnksG6ONTYx7w0LDDgTGE0MrIkfTxE5hqquMO1aA6cmy3sUz2vgQZQ
	FBpavwPo7aIre8+PEfVaawl2i7twQIhvomJGrIlnwN+RD3joWGjlVsH9KnD8MqcaE1djXA7dC1q
	q6oZz4j9QDkhuT+JPY/KgCvJ5bxv/JRdlWXf+RV5ylGEdSDEigt+HTOFiCZU1iuvgOJFod5I=
X-Received: by 2002:a05:6122:c107:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f17c966a52mr3191117e0c.2.1797246820077;
        Mon, 14 Dec 2026 03:13:40 -0800 (PST)
X-Received: by 2002:a05:6122:c107:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f17c966a52mr3191093e0c.2.1797246819583;
        Mon, 14 Dec 2026 03:13:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm169988766b.52.2026.12.14.03.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:13:38 -0800 (PST)
Message-ID: <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:13:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Doug Anderson <dianders@chromium.org>, Michal Simek <michal.simek@amd.com>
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX/zkVjsWdveJM
 FBcWNG+ST9TAG5KBTn1g+9aKBaBqgjcwOu/nEwOIFe2NZ1uFDPY09Q5JHZf5WvePsmOYVwwVJ4t
 sJOjqH3kVnstlwlLXsq1tLSN9W3mBs+cwIlBUs4zaRdUE1S5BAqzRmT0hc4boBxRej9eFvfdmv3
 m/tzSbe1hNmZghl7wp3mNJmznSkFb65c0iru+Osz4Ytcj1rm1WEYmyTm2m8swMZNmlpHirGg8Aw
 b0H1dK0r89ydn0GO7sBorINT5E8+Bxv9grLoxdfVnASg/uuwwvquOtsCecGsQfZsb4qWwu3J6RN
 ZLC/bP1XR1MNU4vc92Ji0irgRc3c4SqJu1Husz6Q0NHIDb8S6PV4zl2CAiK4DSDZoMKPlNDyQ4B
 kzSH9hookOoFdXsv87DlMcHkbhMQRZE+L2MH3JTTyGW4PaLDct4TRno+E2t7y4pvRHiONC416N0
 Z8amkqr4KM9rhzAK+Iw==
X-Proofpoint-GUID: b-X9copnV98F16RuwgkN48BfYSjJmLsA
X-Proofpoint-ORIG-GUID: b-X9copnV98F16RuwgkN48BfYSjJmLsA
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fcf65 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=jDBUbZaDFEpTUDD5nVEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX1FzLeclBx+qT
 r8cEYhKPiV07vEwx2ZlNCjMQYFWaw5SvtAkbMnanyaOrS44M5jH8gF708phTUs5Gl8/x3L/sx3C
 ocBBNzKvwhG4e21oOTzF90g2k5B2qQw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031341_990975_03F4EF79 
X-CRM114-Status: GOOD (  17.89  )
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

On 11/30/26 11:48 PM, Doug Anderson wrote:
> Konrad,
> 
> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>> FIT image to be built with:
>>>
>>>   make \
>>>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>     FIT_COMPRESSION=lz4 \
>>>     FIT_FACTOR_DTBS=1 \
>>>     image.fit
>>>
>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>> FIT image matching what downstream ChromeOS build scripts
>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>> could encode board/SKU matching metadata in configuration match subnodes
>>> rather than combinatorial `compatible` strings), and helps community
>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>
>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>> ---
>>
>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the Ack! One thing I just realized is that I messed up and
> totally disregarded Michal's feedback from v1 [1], where he said:
> 
>> I would consider in this case to put it to any folder. There are a lot of
>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>> structure.
> 
> I don't have a strong opinion either way. Do you? If I put it in a
> sub-folder, do you have an opinion of what you'd like it called?

I'm not quite sure what's the subfolder supposed to do here - just
hold the ITS file?

Konrad

