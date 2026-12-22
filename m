Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1A0606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3KKFBtrB;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UfAQB31D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TyALgSej
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6uPikkPrzo/yXSe/JHlfYC09/nTvMtN+iU38F5/zBMQ=; b=3KKFBtrBOshNcmej827u/gDDqY
	zV70wQmIw41z0AWso7z30SulvHfdJPKVg/SMsV0ZpMoEdBdDs2C614EaZSPKaQg/L58zC6aujm1ae
	m0rin01Ve8AytqNouoAB/3jYbvfGTwKzoY47xaGqVE8x/j7P2+KsmkEVs+S0x45PXP7WYTOFJnDCX
	Fk8FFN6ZZkCak27nksxRE3xGya+FK7n2qra8o7wrCJv0hbYFcPlOuBLd9NTNX+/i4INeCGHa3ErRq
	s2F9j9H3a3vrWQsxQIeMIf3MABE0uWZevFY93AOwQQqhQvMY6BhdNmRLer5odspGRWWOBL2iXZWW3
	MfV2ogWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3BC-0000000B93F-3qJI;
	Tue, 22 Dec 2026 16:57:38 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3BA-0000000B92i-19AL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:57:37 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELhuN1773893
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:57:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6uPikkPrzo/yXSe/JHlfYC09
	/nTvMtN+iU38F5/zBMQ=; b=UfAQB31D/WZbzfD1iPFDYOAxC7Y1BoCQJP39NF6J
	6qeqYefXuIIlYWkglcHRhnF/ipbDWBdfQNKfQ3jSAgJiWfrje6hTTMXt1wAWFYbD
	xyg+vA2yg2ddrf5zLKtzql0KMZdjNKRhVjI3xdA8CnbsejCesApZNIu4qRTTy383
	7mg4HhuVbVxBy6kl290aH6YaVowFNj4OAQ2bl7GK6QesglbE9mcIhBKv+V7x5+3v
	fgAMMPP1na+AI97WVhJI0A9kcSngfjYSlL9EkuznE1smxjreMClty5m1ghw1w3YM
	4VQxTxdB3cTW3zaAmFA6VcuE5n3scNBc82JtofmkTs2DnQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqrm80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:57:35 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7607efe98so11752555ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797958655; x=1798563455; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6uPikkPrzo/yXSe/JHlfYC09/nTvMtN+iU38F5/zBMQ=;
        b=TyALgSej6eN6+hJH/6EMKyts/kg9CJkqn5HBnaAO47qN+ef+ozvzIbBbzBSbJHUKSO
         TzgvUB2rkApv9WEoRGBdDmlldO3cOt1Rx5mupNfZt4BgJBLCR5b+xgcv3/Vj51vSdqJJ
         45FYVPuP+o0bbA8kiHNi3V50nt/ukaNie3nIbowMOGvKxUbAtlxZsbHcttxMjWOavf7u
         itLQSWRWtzZJ5ItkveRPcs+XJbvieWRFP+AWQIBh3bkZXjkDDyCtWhvKQczdOz69sz7F
         ANvsXi4YgOoXOHL5+m4+X3G5Vt7wAK0hGz3mjflrtySEe/nDQClMs71QI+pUdICjDkc8
         PHiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958655; x=1798563455;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uPikkPrzo/yXSe/JHlfYC09/nTvMtN+iU38F5/zBMQ=;
        b=ujS0izHoyLMhz9w0W9IQ3RpD3vcz/mZUrcVQFsKk9DZf7RKyg8ZQ6PaBByz2THzSGg
         Z6WkSazutTiPe7nhf7lr4FOPylAGTmv5EFNpwloKXKYO2CfbsPcLR1VNcX4XAMsl9Blq
         7EzIbjJAjk75xHerrfpCmAY59IjXIg3YBoIE3peIymiYyrjoo9vj6oeQULmltG78cGex
         Garh5Fwe/z8pK/9sOadhdplrtdgKgV82eybqMu5HYxfDbPYNfYfFHrjm6YSECEJrL+tU
         pyU4j5XyEdV+023stnNS0UGnsHMNjL5pY/SWA5ltbhJUbssM4HFHkT3vVyIdJI5QikEi
         r1nQ==
X-Forwarded-Encrypted: i=1; AL+hErEug3fwC2i4JLKKtvhWKH6qYTxO/8GYu4uxsFfR8dYEPzXLBICcooqI9jdMjAgOfWTO1NwPgCfGqHl211VoTDEg@lists.infradead.org
X-Gm-Message-State: AB4q+uGR7KXhtbFT+RHTX0zwKHyEFtnSKfgauNXXGZlPKliehJbh5/H/
	LXYLKpBakzIaTsvXjjTt26V0hIsfvIu97WeX+UuBaFXcJGrQL5i1mM8qna92cPqJeH+7VD5Ulma
	vp9WdeDCWYEQ4r/5LpOsmSBa3eBXmmAbsoFCSyuirIx3Fi93kp6z9HpbuVF71MHO4QWDCVYIylI
	Xknw==
X-Gm-Gg: AZFdTZcXJe2gjJv6gwfoT6zN/RlGLl0oFiNnAuPaa9tALH3RGou+/hSdoqr0jOijjtf
	0padAhdGxBfu+z6NJoJTs38rSyPDRkDAX5qcPMhS5r7CBKdzBKhQ+V2chipfQNWsBLVMTrtom9/
	NNIYMG2JCgTamiQ1ucwAdaRhd/OFxF3nGM0ACoxYgs+3lf0uin0C9kq+lz8XniRcUmkQPiqGLGy
	SXDcX1C1Me2+JoXvKXSt1mjPc1NKdoHR6CdLUctEwGFQOgz47ghkj9qiwcwUctQZRJ6RW+DisY3
	JLkqK2TGICI6krFqkPOKrAHXSWlZeb5RAf/3tfxP4TursZmkcKhcDae7pY8DdZ0jzOschmJPUqh
	XX/6lDqRWWcuQFyZdCbvRax8tqqAkFXIc2wq+JvnoUz5sBJxXTIb10nTJ5Y7Frfldy6Lc0CFoMQ
	==
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2551381a91.67.1797958654699;
        Tue, 22 Dec 2026 08:57:34 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2551333a91.67.1797958654103;
        Tue, 22 Dec 2026 08:57:34 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm17699794a91.7.2026.12.22.08.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:57:33 -0800 (PST)
Date: Tue, 22 Dec 2026 22:27:23 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <ayqr8+tDRs91frmC@oss.qualcomm.com>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
 <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
X-Proofpoint-GUID: q8k3TAMJDULo1f7cHBrCcXL9LeAfGLxU
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2aabff cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=fqhkWwEkq8NEDA0Fh44A:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: q8k3TAMJDULo1f7cHBrCcXL9LeAfGLxU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfXyY4sQQnaBBr/
 RUcHzwD12A6xdFlBo4AYxmsfXpJXW90VrxWeJ1eboxAVkHAI8wT9/b2pdouVpcqxmcS0GNbMxgm
 Tqwwm6pjE7/hTPReqw+sr8MnYXch/l8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfXxOIVA/VgUPfs
 bKXJBtjTmqtSpuvgFwL1xqPTPjPC4Jm7Yr9DF4vPSbROQXiRaeXZp097rskBUy1q0M5gnBIFuzl
 CvaMoooMVTSB3XieejFKrOlB/VlMPjL5xqD2k1zU8D2hRPLtE6gcT9q98tUtmcECFHxDgMj3f9x
 BpX6asRiA38NuBQzkIygcH6MHziiAdEsQn3lbVUuUoyo6ifwb7aTkI9OPlCtNfsKBnM3WvEOdZ1
 tdCQgXKLPBZNClZxSq+w7gzM4ZUYNK4IKhuUYqu8Y3p6n8fio0+qTCi3fmVb9AZPdXWIzEYA3rz
 1gla2hVLIVMsIVWqc293MUaEFvEEEg68DOY/mjhlmDG44qoxQ17VWlfIRfXCwJDVKdruG/yDVjK
 U5JYgefq3qpb0hmn0fksaI2Vxb81gZ/25XhouehZKTPAFp4FRJfg44KjD7LtZoZUIaXhSvAG2pl
 LvE47t10v1sxIVfgmMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_085736_314466_AFA92F9C 
X-CRM114-Status: GOOD (  36.71  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 07:36:35PM +0800, Shawn Guo wrote:
> On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> > Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> > DesignWare 25GMAC IP.
> > 
> > The Nord integration uses platform-specific MTL queue, DMA channel and
> > timestamp register addresses. It also requires wrapper programming for
> > USXGMII operation and an EEE clock vote for PCS link-up.
> > 
> > Add the Nord platform data, select the DW25GMAC core, describe its
> > register layout and configure the ETHQOS wrapper for USXGMII. Also add
> > the platform-specific loopback control needed while the MAC is being
> > initialized.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> Hi Ayaan,
> 
> I've been testing this series on nord-rrd, where eth is an AQR113C
> connected over USXGMII with in-band (Clause 37) signalling. That
> exercises EEE, and I'm seeing a problem there.

Thank you so much for testing. I very recently got an RRD board but
didn't run into this issue (tbh, I haven't really been testing EEE as
I am pretty sure that the link partner I am connected to doesn't support
it).

Anyways, I was about to send a v2 of this series after reworking the PCS
driver and rebasing on top of Jitendra's latest version for DW25GMAC. I
am pretty sure that this issue will persist, since the PCS needs
additional programming for EEE (as per the databook).

> 
> Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
> XPCS receive path breaks:
> 
> - on an idle link, the MAC counts hundreds of RX LPI enter/exit
>   transitions per second (mmc_rx_lpi_tran ~42000 within a minute
>   of boot)
> - SR_XS_PCS_STS1 shows the receive link repeatedly dropping
>   (latched-low), sometimes with the fault bit set
> - traffic stops, and most boots end up with a link-local address
> 
> What I tried, on a failing boot:
> 
> - disabling MAC TX LPI (ethtool --set-eee tx-lpi off): no change
> - setting LRX_EN/LTX_EN in VR_XS_PCS_EEE_MCTRL0: not reliable; it
>   recovered once when written by hand, but having the driver set it
>   at config time didn't prevent the failure
> - clearing TX/RX_QUIET_EN in VR_XS_PCS_EEE_MCTRL0: the RX LPI
>   flapping stops, but the receive link stays down and traffic
>   doesn't recover
> - disabling EEE so it is never negotiated (STMMAC_FLAG_EEE_DISABLE):
>   10/10 boots good

This is what I will do for v2 until I figure out if EEE works on this
platform. If it does, then I probably need additional changes in the
XPCS driver since the databook version which I have has a differing
sequence than the one in the current driver.

> 
> Some observations that may help:
> 
> - With an external PCS, stmmac assumes every PCS-supported interface
>   can carry LPI, so EEE is enabled by default on Nord.
> - xpcs_config_eee() only programs the VR_MII EEE registers, which
>   read as zero on Nord in this mode. VR_XS_PCS_EEE_MCTRL0 is left at
>   its reset value (0x899c: LTX/LRX_EN clear, TX/RX_QUIET_EN set).
> 
> I'm not sure whether EEE over USXGMII is expected to work on this
> XPCS integration, or whether it needs extra PCS/SerDes programming
> (perhaps related to the "eee" clock this patch votes for). Could you
> take a look?

Even I am not sure if its properly supported in the HW. Thank you so
much for all the details. I will tinker around to figure out a way.

	Ayaan

