Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2461606A326
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1M5QFpJs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QwyFbW+G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=; b=1M5QFpJsFUVr8oMvlp9++sXT9o
	ENrAA8yDAoCHZjpF4BwOIRfyWwJamQkACNOhPu7ZuzOz5RtvlgncWuAxakqvhTqSm7V0cvAVnJroy
	p+K3IBcBCT59mLxxfNmzIQnqxfe8Tvt8AssfuQHu2eGj9GSxKKdnDKMatjm0TRLP6UwTtFjXrAXwA
	ILzXfSVZnyAhu4b2b1FdldrwK6eoG85OpRRLfzYACptEmAOspxCDRXBJbb6j5dszC68BgJo9LHQnK
	O0yaB70VgFbKwvWZPMhLXI/P9hY6UDJq769CzBWyCSrOuSQO9O8sODZbPdZg0iQVaiE3EwQqg/fge
	NCb3VP7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRkf-0000000AVah-3pgO;
	Tue, 15 Dec 2026 12:35:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRkc-0000000AVZj-29nG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:35:27 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBqEeo1748712
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YD//LBrQTM6vPfjIg9YEM6zB
	ImR9UcG4mszQNvIYegQ=; b=eE6QTtsM33Rb10qHw6VZVhc6rMlIZRv0amDDyCW6
	0Z/tWsM0Fgq+ii6OYB2yq3iiusfyYwxu56uKT1brriiz5sCiEnwD+GPUAquScOm/
	0HbHIsFP/Kl/r//3vvnRNH9Ly10FexuAbT3XcNMyx/NTlo46sUEzSVbUrNVAxagJ
	BHMOvdQWY0IT/scEcHCepRAd/+mjra6ijzIcdRTeIr136WWVevDowNjNWtjxlcIK
	MRu3TlM61lJi2O1Gw2sERsWQhDKKbSoC3PIu2qkWB7dWVkjDWGxB+uWwffb+FTDx
	7VRrlNZ0zpibvpDqIInGqfbhdp6SdzDNYz0G3mupehvjCQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1k2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:35:25 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f803d850aso11481691cf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338125; x=1797942925; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=QwyFbW+Gb6zr8DidAy/0L7KyV5KXqHKJHE8gLfJgTXjXyK0/m/iEu2C2Vt5uFfg9RU
         kgqlUV5P36XIKOWnIEJJ/YMXYuI46iwrYUl6sqcvma7UphaqrJv+LW4SseWFCwN7O3Y2
         3xR4BM6TZzm5YBnvTSY+nqXOLrRNexwhbGc7ZWLxe3YVZUiIFm/SWrYxJON3p2CKIByK
         1byptY7vDXbSow45lc8XT3MUwHA6srJDSnOH8zF2VUfZFDKIrxiibp+hABiHdD4AC3oN
         og3ZS8hUplNZmlsKMb6MLjWu8fYNFAg8jRP5q+dVzpEuj25I1W6V8bijCbl68ZVc0PMz
         dymA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338125; x=1797942925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=S70/VbVrYm1SZTDoPPxYql1LcjT6st1RSlXtcifQNdmQa9X0v7CckTDqVWjZ23dZxe
         Xy4wF3ZopdlhUyQj1K0ZGpP19yb2vc8GBKRGch8ihlUvZChweeeRBpjFpLN2G5vemM26
         6NEm9hYez1nStB7ZR7gZ9IMdqqnT0mY1kMEMV4d3s6kDTJhdVZHWjgYw1G/Ku2SvDubF
         bvxN/D17AUGJH4ncsEhZVPonXqXvpsnELBHUAm2tORJPrsicGNr4K34QBZ7pGpkuM4r2
         Tb+V4qbHtxEyOHLWW67HDMs7z5lFU/FOrI42JHktYp02nufOCr4ISnjGoPVPEGohLxhB
         nZmw==
X-Forwarded-Encrypted: i=1; AL+hErHloU+s6dMmMC5v3Rqq0mGz3w+7kmVWPTxEUqmZXpSDyA92v24ZgjD8/ktDZQe+5UOQUStS9FBsn4xfUCdZ1C59@lists.infradead.org
X-Gm-Message-State: AB4q+uEmXtFQEGBlyQxqLU8R0jP+GUVZkPckT7wRPTpRAijZAcJppP02
	jM5X2zYNBT3yx91my95R8/BRy5XH5yL9ZPra8njBJLCfhaIKLL9xILuEcaTtnRt7Sts+uXyBQxU
	MyS2quxa0LJXfdkkAe6ClrwsV2+KUtO4Ut2tEbmKEzCJ885hNBvyC726CLQ0VsXuoNksWf2oUaO
	e0HA==
X-Gm-Gg: AZFdTZdspZc98MeN/myXieZKoSYZjyU4IERe6AtFiphJC+b+GgKr+2iQzzDImjuIJ0d
	/UsjBunNcVPHyITtYQVQPVP1yRafFgAfYLaYpCfOz7HSRsdjmL0LmlQN93xdKEa3x18g9+oNFiF
	mV8JbTi+shuyj81Hdjk3PUGtNoeWU1LgxM43/BFl1SY2/0VS2gTbDLkbmRYwnrZ5ZyhXte+tb02
	W8lUKmcU6WRsBxK3BxdZIUsbvJMBu3LMp9WB03j9TREI4ErqCNVBpmuGyF0yY3X5ErobxCdfkxA
	GNBKYw575sqEOHTQ+vHZwaC9XYWhBxzsCS4UArGlBpokmyfEcfffX23mr22RoOS/EwvkWiArbvp
	xODApeElivP5HtwTWGYo8qZj4tXsbs1Qau4g8ryX4Bs8zavOwAtgZd2F8a98UMDsWW7FTt3wX5Q
	==
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27484161cf.70.1797338124817;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27483651cf.70.1797338124183;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm42987865e9.9.2026.12.15.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:23 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Message-ID: <yyxepecgjfgp6pwwocmzpvy4y4kdwzvlvkuhmncczvhpqxirxt@rybqzxuhmlat>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX/JW8GC7RwGF+
 prTHa2ed4E/NN+uPrT3D7j5MYvuFlcx1WF2Bwb9jI4NeqHldJtcwLytgLwG47LBCLCUgyv+UWlr
 HooOCUr0OGypOLC3EYccYzt2YGLXBjo=
X-Proofpoint-GUID: YYzxmZ2PUjwqhGQjchwjsbnxpzR3ilg3
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b21340d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=gef0e391dJ086drW15gA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1YDic+nsE3wf
 sFSgqW6QeGrBMw0bk98p4X+Yt+UI/zMsEhoCa2U7UwabPwpZtJbyBxc+FiK5J/UwpIuyhbH3DTl
 AtH2HgsQeu0yVH+ietmldytuZEPKw+OzgbyNv14ee9Q5ttrDxZLk1lJ4cTxhIIPnu3kHRrkoQTR
 nSzpq+DCGFdT+LIva34g4ASKArb2edbEUPYvGoySKA20CSmRpKsaBwjwlc+iDoBxM1X5MHr0v7W
 Q9Z0o+IQHG5n14xukrZ+0g3dLQsVCyBQ/MtuvulQQLUpVP131uYwT061sEL3O2ZaruvCCLiDvRh
 qxCjsL4hTn0qlXpQt8sLZi2Ai2crEfMLMCjrEnexO3jfN/I9U/keal6h699CxW4rFhCUOwLPbAc
 X2ZHvU+b7vJCt8IUMvM77MCo67AKIKw1YpHniZ9DU/gQocp06D1syiRmDzzhqNd254Jr2yP3Txs
 Rf1aQNL6ryDLTBZJjIQ==
X-Proofpoint-ORIG-GUID: YYzxmZ2PUjwqhGQjchwjsbnxpzR3ilg3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043526_674951_07831642 
X-CRM114-Status: GOOD (  19.31  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-10 14:20:50, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the model and the compatible for now, and the rest is
> in halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

