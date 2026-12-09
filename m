Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC499606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yVjKDXoH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XuTOSojc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=; b=yVjKDXoHTVZjE4TVsw2GIxogMy
	uITW91Nr7iwf1EADMI6ppc9ve7iYWvrKAnAwtvRLFV4ldTKXwkQYKG5k+GBmUZMwVc3fdUmd5s5uZ
	OjlZSM2rCOI4ugw3d8SwuR0EJJUKXiergXOB9lCJZJP2RzZPhKGhJXRmDa/7tuYzs3X5MSnPcHS8l
	oxch3kqXIyoFavMuhZ5m9MwAuLd822HXDP8YRLGFl5ZyAeEtW+qyGowwrSEatLSZbkmhtkbchUnR2
	H3LWnUgMsjxw9hhftwNOOQzi7plfApRt6cCv/i5aIfxwiuzvI6WwgFEJn7gIUzSAUf9Jly5g+WMSh
	YOXw0Dmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJrr-0000000CUUo-1yAk;
	Wed, 09 Dec 2026 15:46:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJrp-0000000CUUJ-150C
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:46:06 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee9GL1658948
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 15:46:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sxTGXALZJ7JENmVnMdzvft1K
	sGl7ybtEKAf6b74A10o=; b=XymdgO54A2+aPhbf6f90dxTk4IREm5Rs+uEjKdBV
	uUDgyzx+FBjcQ/ReTCIu1JutkB6onyiYTvJgUf0rfQyMZ82t3q9MUfSz8C/2fcOF
	8b52XlamnutyPWFuPDFLUDjlIoj+jduKz9hE44RqflW2pFOUdJTEsoYupoPdfcpY
	hlQqft0S68MsXO/NB/lt3fj4dJ1Km97Umb0H20oOfOHPbOujbWL8pPMhipO756s+
	LaoO326TgrDGuk1KSGYw4WEpmR4KvA7698tzLW4AQvYWlfBtpHYITUujYAkdUnPN
	Ymv80L6Qh5KPRg+z6hUowHVoyQmsEDfQlbefPlhDbua8Eg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8c5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 15:46:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53661e036a2so19321441cf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831143; x=1797435943; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=XuTOSojcwoq1tqfg2f2Qkpx21zZqZKRE6XGc3jB5h47Q7YQ9qzA8Q9+abeNxBQpmZJ
         qQQePygJfn6OGc4kDf06CsBpSkgxNkmyslmY46Az8uwJuVcN6YrIau6Lllg+X3X8tRdb
         tq5oIiJkSMqZyUPzUmISTWalhUxYm2q5lpsaZ+IZTfjDz0WCBnCm3kj48WuMIxL/uj3n
         +r+2Ycw2l0qQ6h4VqqanNFg5uz0jknpnoPSI0dgm1bLZBEfGIP/O8T9SYlaBnKIHxlmp
         BRKflrloUnvuWp0H2wihoaq7EFiJRzbX8D7M3dmyz7U3cN4BG+0KU3+DpajDrxpZMKjN
         2FhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831143; x=1797435943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=eIyh4YetGCj9EIqwQNglsc2Cv0wuv3CADHxUHYXYvn4ykwwKbS4BXxSkXkVRMNKeTQ
         HmfIlxrDyh+Hj9Q1PbnAq5a/99RbN0hHjIgneTdoqeutqk9OezdTCZ+NqFSc+YmBHthR
         LMr3Jmg+5dGySF9otkaE9PsRgkZIisKyHHFztY2nKD+vbHDzqTD3nZgKqMRRQt2+592R
         uqV+Fjeb1B/RZVeb5G4RPHg4YjiSsDceLpyTGydbUgp1ujqdJqPv34k/TVSW1w63YR9R
         ul0B0dcz5CZZFMaHV1uZBuauce/s/vTqotTbPTY8Drjw4ZXm0Z6F4B75lUXEF6pEcatj
         4hzQ==
X-Forwarded-Encrypted: i=1; AL+hErHoHPZQT8gjMqZ5OUuivHi9RsnbVzgHrrWYwD5A5X+oL2IPdy0ggmrAsbAQogoKIR8PL1/U99XVXaBm4RS8eZ48@lists.infradead.org
X-Gm-Message-State: AB4q+uFSjiQrejXaU7JD2ANQumYs9p1DCELSHGHSmSVh2tQURC32KpkE
	NT4mDw9AKxBFpAJpyMaLWeDw+TBLW/3YOs2LyPxSeI893pmYxXkeUCdnRmThsxKNuSSuCEIl/vU
	L2ADddAxVdX5x+VeykviOusx5JEYd9UrAvXsF0sK3mfYBhxEd7GBkqtOYvjjX/PPfAEBoswIgee
	4TtQ==
X-Gm-Gg: AZFdTZcfH17Ix/mymauwdhUalwqNKBjsBNeWBf4sMhE3M9Z7O9T1x3n4GK8MRYBOOXi
	S/9pfsIbewyWjY/ooP9npRKxJTMN4nG+6txuGNlMmsWBlgLsmkQ3GgEG3LyU5+h2vHC4Yy3XTPA
	TB4JC3MjaqTKB51ZkwK1yDx3Ks8pqyM3aJRGVI1qcfHVBRBUnZcg8B5IfwzgA/lR6xGhqFGL0vj
	d9z5ArJyv6edcdRSVgrxAKGUnESEhWwMnOkofjKr7oM0fVUulpEznra5MhqWtgei4rXOSOkD0dT
	YgljVCeBt2+3mKz6znAM3lckgQNBEWjvdF9432SX/yrIerlYOizaXgc3hSPfuM3iOS1mWUO/uW9
	iqvgmkbKE8McOXyNiFDsV5v7irOHMUtOWFpw6bkxPGNmsjmkNJxwlBUtvm0YKquE0R7Ae
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41901111cf.46.1796831143002;
        Wed, 09 Dec 2026 07:45:43 -0800 (PST)
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41899291cf.46.1796831141874;
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm51769655e9.0.2026.12.09.07.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Date: Wed, 9 Dec 2026 16:45:38 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
Message-ID: <axl3oiFRf6zPAylk@mai.linaro.org>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX5Gl0dVi4V80y
 eFiptnqkVEzQNw/BRcilrPmDso5qMclW3STzrs/RlLIvB2PSH/oVthhaJfWfESs63o3aOTG3gEj
 xLTXj0nMRqgFVs0lQLQveT4HZDn17ec=
X-Proofpoint-ORIG-GUID: Mq_xS0oJcmq_a1Twg41d8fO30swPQs8H
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1977bb cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=FpJZ3zaJYtZe58H0xY4A:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: Mq_xS0oJcmq_a1Twg41d8fO30swPQs8H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX3b1bwK/X0Hlo
 UWdyqiGg0yNkSUShl1pT9zRbLbdXnkdfxmeMAXb0c2uE0utvBcnmlhTPrQ/DZmOtK5+MwcQQSHC
 17Tg6eY9L/uiwpoW5hL15pr6bwIRVg5GNYj7LKNo80LlFys5GHJzH5IT1Gu/rgrfsGyZPzP8uVq
 L8CZVaZs+fUAnBqLXIwLHleCGNn7Wh7r2uG/iigWYj7DBc0xzlfzXvzyOwxLZRN4qW4PLidvAiI
 WVPPOO2OrqShU7zbxbj54kNg06vy+veDllr4hR441/hjv53zatM+hukz0e2+uSorqY2pEzciBqO
 jzVtTqWMv+sCkidAJzI8OMuYkqZ9l8RVZXUdDgvzRCeeoYOsMGcImbZNgkwOmRxoPWRPUSNpVOi
 BI9RRYlRT31uNC0S2yfaLyWjNSrZk5x1DXE7g8rqsqfOYys3SKRUfv0NzV01ANJRmbqLrLNaPZk
 wkdS1Yyv1d7a6fOtz8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_074605_420333_EF03E9EC 
X-CRM114-Status: GOOD (  12.82  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:46:21PM +0000, Stanislav Aleksandrov wrote:
> Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---

Applied, thanks

