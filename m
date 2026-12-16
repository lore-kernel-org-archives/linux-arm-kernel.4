Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546CD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qx6EFRnE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK5rj4Ie;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hPvmTayY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=; b=qx6EFRnE8yLI/W
	G464v3Wgrw5WNfa4UOV7d6357IXY/38LO5hs2X7ShDZOhPEkkX0PoDHCwGRLjmnxmrcHTvFsWIpvT
	lUQj87klQHJIIOssZPCyyIRB5ezW0M7Ii1xE3HmWOKePACbzU1lQ6DIc8CS181ZI/nDeDbNE82seg
	r7SDWwIW8RttsOts5o9lhwpj5oHSNbsCOmPG2V10klsYt1nZRBwyS07eXKKo/5OEVBNnVhzYK5ahG
	JX/SapHLy4RiwwXqK4M0+78JAvFZl07Oadm01R0/lhTJPLVvYJMFC3cclN5haO3KzCLz/GQywTCm/
	OhKLerCoFBIDHIDIAyDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmoj-0000000DV8i-39gw;
	Wed, 16 Dec 2026 11:05:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmoh-0000000DV8C-1SdT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:05:04 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8C1DH939858
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=; b=PK5rj4IernxL51pr
	Jw/oVqPg6xJmmaRjCM75bYEug6xdm0Mypn3AwLqNJBbPzwVJ5Iatardeh86mT8bH
	dzU8oKSrlMld3L2PwrFMyppRJiu6nEd5YmVFUX8eier6EDPYvm9uH6rWTB524aWk
	Bvu9TyRcvQSyPI5sgk4+pnDR1vMhNu8qDRxsajQ92Zo+Og0oYmgoi3tgae6KsHvx
	PiJGalWe67IHHQF8woJ+121Now+plcQS9vB7cN4WMbFagkCRWNVEP0dZ+Nzk4rpV
	x1x8jCe28MoU8gz7smfLm4JcMhb7WdXeHwje5TBwtNCsCQoNXG4EDc42IVeTXFZy
	sPtN2A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bcph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:05:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so3126191cf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419101; x=1798023901; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=hPvmTayYMv9DjQGxFt3PZ23G+vR90cCVpkpR1fEQ8i0clwC/8PkcPLfx605lCv12kF
         5/gQ/TvbsIurr00AhQ2bQpQc7JAtDCvdRfKxsxAZ5BxUReHHA2Xn8Kfw5Oxngpk1HWlp
         bR2DXyecQWP56TdIusWqvC9m7UsbBmLBVIjZ6z7h/06bUubBKvDJgMWe9yinx9lLCA9U
         G6xNxw/rTv+eY8nDnix5vW2hPdQe9LwSonkLSaCiqSzSguMtMG+wEF3XM4okFQsxBfCJ
         jO8p9L7uqlW6TXlwiNTUtn4viFr49SayvZnnzjEIvIwuIlqXM8p5uDNCEguBaTHbktTA
         Dy4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419101; x=1798023901;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=EertqMswXcL0fC7fulczk3vKilvPOq4CsFOHL07nzmoU4wo9tWfaP1GTNhDElK2jDO
         wIdulyJ0dZo8NNb7WUNqoi4WMpbyQrCZrNd6RL23d/eZyVj1bFgq/YDy9J+Va91kTqnc
         Co2jn7v1ChSMaddtonDj63qnw3KFg3rnHKjwF+jiBppTSNW1QPKXJV0u4WGh+s81fpG3
         xg6Rpbmh/0xlQ1S/aBllz2QOy+uGRwodJ29OkdQJLKniawgcNYrZ9J41nleOIhQ35RML
         m7edau++2QMAxo2NryhoM9uFKAI7lvXXghe1Ir280AbaHHfLYEkhuG4AeztxrhbRFoLn
         bDkQ==
X-Forwarded-Encrypted: i=1; AL+hErH5RluAFiL4ia9psXBEXdzpDipCrHlEGtIOB9hWWqg26jeSbX7cTr21iiUmnLKDIeHaotGUcJ3nCAzbAK+aFSLv@lists.infradead.org
X-Gm-Message-State: AB4q+uGwKqT8zu/rRbBLJZ9EnUkgkPTkFtt+4BWh2Uyxif/8OcWtS20+
	BCNRKdyVk46MTbdYZq/FguI8xplWQbKfmeFS6cy57C35DlLvmGsEQj7Osz1rm20fSLOs7gNwVHZ
	T4RvsP7fG5Ld6ywRsTHhRhg8npWfg7kX1fzhffSJvYJH2tp72bM8bVbuBlNT0dgibzk/Z2JhPaj
	8xKA==
X-Gm-Gg: AZFdTZddLR9Dk/ef0XtFPfRlD2aMY4CFSxX9v8THBNthG+ijWycIbaHDtWC0VJxxqeh
	rqCkjOXETzy5qqerPPWI7ks/36E/5IVhyy5J7iPlrBecbYDoGGzUOnf0h9Tar/A7ywu5sSN0pVg
	4W24GP+RKc2lqjKP613FwtPZ75EAaJriPfo1QfCmzluFP4UpHvwterE1JxeWHF1ihfSkX691PTU
	LOXEKo0uhCoSZVwMA5znvvHjmeBlm2pij3ZGvhc44AooqKuIy7veebSkztv7BTx2+XVeJLA22yu
	DMnhe63zjX1JghYMDsGWwcCrTq0AG78Wbhbiv8dbGwVqTPpap9jauv4Hpr+lhYHWxM5ebhVggYJ
	TxYak+RCwSnRoNzBuZMxVQRn9P2i/trv/Kjt4/+IJt/ThyR0R+N/YtTcxmUjH40NrUHY2ZU7/ZX
	1lU/A1tA==
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38046281cf.1.1797419101212;
        Wed, 16 Dec 2026 03:05:01 -0800 (PST)
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38045741cf.1.1797419100632;
        Wed, 16 Dec 2026 03:05:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm68025166b.36.2026.12.16.03.04.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:04:59 -0800 (PST)
Message-ID: <d8a8bd3f-2c21-44b0-9387-a4bd91bc2da0@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:04:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Luca Weiss <luca.weiss@fairphone.com>
Cc: =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
 <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX8MTsIEBeikUT
 JxyLClmklHDBzKXYxRzGoxlyZmdOLTpEbAlaQCMn3yugLMyBcjQkNGyizpWDzrKnh7G916Z9Ldg
 F008w5dUnZX2hYteThArVWqGLclB35A=
X-Proofpoint-GUID: F_SO-4pBjsABAztL7gV_IwaMhU2gqPpo
X-Proofpoint-ORIG-GUID: F_SO-4pBjsABAztL7gV_IwaMhU2gqPpo
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22705e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=mpfPiu8ox980EHx7jnYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX25PtizaWiJIm
 73LoIlVCfqOjD2D0R+Zpm3yZ48QUfkbPeOyuNJse6l4ixGx+Ma8CsavIDXSrylPMGMbmjyFRTXi
 q6eGHzd0QI4xFrMXM2UjZxj7O89hcqDMWU6VQXUO5/56XUltIRIk78tIq+uC/JBjb9KjwcBJEw3
 dpuSZpd7zvZ23yUFphssw84+mRfbwOjNZSsF1juPVvTJ4GYdRm2D+5lQlRWzjWX+E0/G+DmA0pi
 DZawwRu32OkPkKvAktIEphAIcDbhpDlFq1IsJIrUcVABcHH8sxwE4ry+TgRYBV/VtF3ES+P+msV
 ofTOjLBDd/BJVhCv/wHGk8naF+lCqO965bKQr3HR7V7eyN41lNoevbME8rUSftBAwHk0ZdlxZu+
 7ff/5lRZx4EFuiHYbedjzQsl2mAgvBMidufyX8/aTayrGyokxNRE1EAYtovsxWIL2zrd19eEzPj
 upZa6uf+mrdJYDCaPQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_030503_408241_82F66E2A 
X-CRM114-Status: GOOD (  13.98  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 11:33 AM, Dmitry Baryshkov wrote:
> On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
>> Hi Konrad,
>>
>> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>>> On 12/16/26 10:03 AM, Luca Weiss wrote:
>>>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:

[...]


> The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
> off.

:///

[...]

> +static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
> +				       struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);

regmap_set_bits()

> +	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);

Konrad

