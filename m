Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64229606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 05:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WvARKoXA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+iyY11r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZheManx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qUHwqvoJwIteGiyMnWuteqQeLnJcFFcT9d0rO7diQoQ=; b=WvARKoXAhSo8IrhxpzcIJdlKWx
	tSdqUOl5wzbLKTULa72rR3MgEw5BuAY+Nox1uyBjlIeP8azvW5evRbJy5EIzfQ43yfL4shIu81JyK
	VUDGyoIRhrwNyX/JslDc27TxjCU31pO9rbiCFGMT94NUEupNddhUrb9mmlnTMd9ME1CxiH76jIhMJ
	KuOke2hgsRnDLG4zHd0AIsErkBr5du2/ySBCPp+npAHyuaposMRSBLZEOZtmq+B9I9tH05bV5HsO5
	aiRJgWmpeD2emTsTS1i79KTfmjVazjF1zBN7++DlsL00VTnCsPrFpQypfHd2T8WNRr5DKnthBK6ya
	Dbmvxm9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhgYe-00000000TFe-3bO4;
	Sun, 27 Dec 2026 05:12:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhgYb-00000000TFH-3CfQ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 05:12:35 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4QsOE284829
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 05:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qUHwqvoJwIteGiyMnWuteqQe
	LnJcFFcT9d0rO7diQoQ=; b=o+iyY11rRxNKm0oXVGqVciVT0SoPvalpgVDYfnbF
	ZxoWIihpAWEmHn1BHIFpT3pItapTNTomh9ISyLD7OlOWnVFQMcf5Y1x8watoU3Uj
	hOpOzJD9baJFqmIPrZA1lnaPIhgrz5IUQZjFQJjA95n1NLTNmCzSNcZMttFT8VKc
	4JH3pJRopvIy1lBGr+PUafWrgt9LqS6fXtBAhqNMMmrGkgtMjSPObN9elpzPw0PU
	QvFkTcM2FpkeAwx9XIH7GkegyPjTR1YTng8OTIQDurFsy/IgqQ2LoVgLTDH2dKNz
	NT5eGclRN/iEYhYv1fgJz4+r0iZdrNT3cNMISmegOotQaQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh207x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 05:12:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9534bc86563so474093185a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 21:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348352; x=1798953152; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qUHwqvoJwIteGiyMnWuteqQeLnJcFFcT9d0rO7diQoQ=;
        b=dZheManxdl2b8qcxu7z16PYiDGTzXzb/BeOJ+McIzdPEmUFD5BPvzXK8c6/lfyfBrp
         aZTmm313gRYb2P0K6siJTBMs1lFNIlTIaEKuLcIW2v7TUzJ6fC3kXal3f3V+l3N9ENfy
         +uLeHjyK5tjneguSVOzf1xKA6OeHrskkK+zN/EeH0qUzNFJ8/3Pp/gNOXuMKQCihbo5z
         R2YY/WSZPoiDyQ9Yq0Co0JwusMuCEs/VDuj9wjAviW0Cy/lwYrA8g7YWhQmyVSKXDxWl
         G2a2vMf3RNwYpRmAzjhZydk+AFn6bbePTk1EdDgLPTA1I2KptUYjh60ZRjWzy0WeHgQI
         FOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348352; x=1798953152;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qUHwqvoJwIteGiyMnWuteqQeLnJcFFcT9d0rO7diQoQ=;
        b=07F08/C6K7A74wQDxUARR9zNBDxEohbRwk+/TdBHRHeD6NDB4A7JPqoobr2cb272/k
         wfShvn5eUHw++JpFI9tGz2uJTQ2Yu1d4ijycIW9NCQE1V1aj0oYDigVCVzI5Af5VV1Se
         14Tlg9Rp6m73QVv29tlHGrsArQS8zalhz9dBRF1Q3Ol7IAY2Ol0tsqEVuh1IY1hBpDmj
         SY6HtGwyC3dCpbpl9nqXDMvw31toB57VAuNy0PgCrrHYkQPMHAf0GNtzIMBgPQ5OLz8z
         0wO7SNGukkIRy6fksgsMDidLi6Z18RdGDchbyGXa1AvV8Cwy1ITPRJ00Ouieml+WvmBS
         5bqg==
X-Forwarded-Encrypted: i=1; AL+hErEvRwf6ARI5xo1UyYjstv3O3/GBh9SEqQLXKm2mCi+Zh7hp2prxiPv0ZskGDTmYVIzt/+F6v4yd4yJMoIspqFH6@lists.infradead.org
X-Gm-Message-State: AB4q+uHNq8Ga37j1qJVrUmx/ThcGE/5ASMGvBZuDczE2sFeAFoKgdZIT
	aGw4HDwaIwX83/I27EWsCNdhhAi8cu/r9xQV/3H4SNV2XT5a9BWCrc89PGwhHltQ4/UYNQfaRF8
	ffADL6aaX61Gx6k7+pZJASsC0TKCO3D5H9xehgMwc+HSinTmlQdsDkshOhgVY6pwRh3YnB6VStr
	r/wA==
X-Gm-Gg: AZFdTZcjreCEEXRAU19YpaBXITg++XlslxIostdxxGXKuLU4OJGjkQ4Rox3WGJKrIYr
	QizyPggWBr9gQ6GcdlZJ7UkOhJXKqszEqcrO/V4gi/X7Ld2rGwxBDNRN+z5LZZK6sAq6Kd8oNCY
	tAUgmxfGWG6ZTfBhYEfLQcUld3kx/2mbkb+iOb5ovroJzPs70sntH1mButxSpXiNOnVWa+1GJ7N
	49HfKQ6sjZhU3t7kTpmSO5O3Jkoi4iwvPSnsZSyYsKbM5EJEs5eVW4tuedkNfAdkaI6nRx45nZk
	WrlTi054EeSRxRWRj4kzmVoiXt1sFxF6+u1a3IzeEif/z1LOG28u1Hc8xleY8kPxKzqJf2+jrj7
	5s3IcnF/mJOThIH1ZhOIcQUmXIV4xKPQKZCgusdQX+adaOiVheNyagZuJTJz99N+sN52ddPUR7S
	K4fd23C/PJNC3s3A54LhSzBnsWZYOaUyGeA/ok7WKT4+spzNMbpDK9tIYmMUWvgQS3/8JYVCEq
X-Received: by 2002:a05:620a:c41:b0:94a:7ada:a2f5 with SMTP id af79cd13be357-9562ce9a26emr2739424885a.62.1798348352196;
        Sat, 26 Dec 2026 21:12:32 -0800 (PST)
X-Received: by 2002:a05:620a:c41:b0:94a:7ada:a2f5 with SMTP id af79cd13be357-9562ce9a26emr2739422485a.62.1798348351707;
        Sat, 26 Dec 2026 21:12:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5ae8cf7b0sm2815159e87.77.2026.12.26.21.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:12:29 -0800 (PST)
Date: Sun, 27 Dec 2026 07:12:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
Message-ID: <76sih6dyen6c6msxkesqh6qy4q5ytxyq55bhxtunn7adtz4srq@deeirrfkom22>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
 <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX/w48lgGmp3hJ
 RSAdiM/Z/8vzvSh9EmoJkVfwex9pqq9XckaUxfnqebpB6RQ2HsaHgB+V+nxuQ8+t5PLuDoqJ+ar
 pRULnB/YfiVlrLEYgTVjOv4/sUcQyJJf86fwa4Vlqt5wRBpYISVEmZs/jcFLwAPh9fl+WyIP4Xg
 +erD6aTedwJqYJE0CKzAGNzuyoDNLyK/idn71vQ6B/V2+17zFcXYBVscEZUjbqH3ZOviozOF2jp
 XmedgiwOJyQeBAVOEO+f5eqlrQ1ccUgEKnxY7H2NWvg11+UKWyI2WJIcxnza8RvlkfOKyerltOb
 mpwUh9xdtjR2eCtT21Pnsg2XkssouLJ23mubEhEGihUN+3gHVrpCVLH+JjruVFnX4r5KClRNaLH
 1selXAehoz86f5KSsFSWcJDr0N498ukp1SJdhoK8i/zxTGhMn7t9jfCRbJXbWvbu529mT+tNvEH
 ueTW4wDl2HapC7isMgg==
X-Proofpoint-ORIG-GUID: -nkW3qKP5ZBXMdKmKNtUYLz6bFDH-e8P
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b309e40 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=JMF9bDy3bX8k7oQKLO4A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX6gE4Zp7xJKX8
 YVAftqmBrqQm9qLhzk/i7lxUzjHh1wINBpFOSQvceWDHgHABeMsUuxAsa5nc9BnFZOGICDnJ+T8
 bfM7D3tAxU1IaORBvcYiupS2S895Wnk=
X-Proofpoint-GUID: -nkW3qKP5ZBXMdKmKNtUYLz6bFDH-e8P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_211233_977150_8AC5E07A 
X-CRM114-Status: GOOD (  16.31  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:04:29AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> > which runs the sensors stack. Add its remoteproc node together with the
> > SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> > +				fastrpc {
> > +					compatible = "qcom,fastrpc";
> > +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> > +					label = "sdsp";
> > +					qcom,non-secure-domain;
> 
> Do we need this? Or could the driver use some adjustments?

I'd keep it for now. At least it matches all other SLPI units.


-- 
With best wishes
Dmitry

