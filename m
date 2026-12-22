Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB71D606A699
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ONb0iVRS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWbD9yh/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mw5lXUhH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=; b=ONb0iVRSWKKexEgAxs7n2LSJAg
	SDhrK7wu8iyu8r50MVnxd9z9t9LFs3/nKfFhLxK9xp1L+VQaF3v4jehwfM8iRgphRkQDJx9UmCxlt
	0fU4Mgmsnb4xNG/nVri7Opalw+UDX0LGkgoUD65O57ec7uKHcBy/QZraLkWt6tSl9PnzVV7x2/0fv
	faz2CnxIvgpd1gAgYEZpzG4tOWCt7RAyaxVNhochzowebvBcxBtdrIgZHJ3W1x4ZqpuDXXWZVoDhm
	EhbFP4Qbt830I9vYv9J2qQsLQd/iJGzcVzXuZidTu3ItPtDQZ45s/TliU7CoriVSni6mmm/E5SJPD
	JWTMR+Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyBO-0000000AYZ0-01GL;
	Tue, 22 Dec 2026 11:37:30 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyAj-0000000AXpu-1WPw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:37:05 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9ngN83412211
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 11:36:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Hf5guWocBGjnJvUvGtc25DU/
	UbiHv1XVsg3V5qgY/Fo=; b=AWbD9yh/7Scwh3s7V0hOHre96Ut/T78T7e0M6NcH
	hrcNG+oJA6MWlIqLnM3+gSbus3mdvt5uWntF/gkEZbGnIv03qjWKTFILtRjNPbre
	sAtcuxGN/5UrSHOPThOmfzbHI91UqwnFa5uM+VHDwUQjlM/R7RoIFYV8C/cvOeti
	G++k+yTOy6K3xmP1T7dWXfmESZ2Ifzzit5Dwm8c44fZkyNuzbmpo1hSgyeT3cozh
	cunxfi2HbBYzsFL51oP2Aa+wlSnN3+ouR4w3dtdoPiVtlft/KFGIGR5waWd6JDGX
	3WTOlIwvAcCPHDopFxDell1+iHhzAPHcszElezAfcxttpg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww0bmc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 11:36:47 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1002303eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 03:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797939406; x=1798544206; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=Mw5lXUhHYc3cjQHNYBSH0OdqNo1SsiVpViFnh4vn4tDAWkv+0IJq2EcRz5w0RAUBnj
         Nq0p5AlpFus1ge77CPKa+XCfthMp4AL6gsejJGFtFmcdyLbEhExYZmWa57UEkfqW8TLU
         JkTFajs2vNe9KXjENebrSvk/BFReXo1EAGwGBzLDjixxkHJpEhYYIOv/B3uSndnYgbKs
         KzyuVpWPpbI+PDrZTP+9lrbwwo8JauSINnYaqgd9K9Sx+DYbnT3ar6LNFpA0rgDzOZTZ
         GAb0hYuoHdJtfIOO3N7KNc8d7aP2AV9zvX/YAXGzafLZGh2yYL4FvmpPsZxOYWc1upo2
         ZGPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939406; x=1798544206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=yjE1s58TKHMI7wMTpcudsUQUGDXd84rXoRhD4nKoiB55/ek3cw2E6/TmZX3TG56S5y
         hYtduVtxcjtEgpPSaunljuoUTvBG9VKjTL8829Cn4u9xcWYP6VfTsq4WCyhg2ThSvE+9
         kKu8BTW6kO4h+VKSrpX0CV7IdVIjTUehWgEA7G6pEw1pjQ0L7vr7gCwETxEyXZ8Zinf+
         MNz6JZ9T2x2N3AfjqwerHqCp6FfxR9CPoeYJmguCgz/NAZ3y/uadED/DJ/QQmd6KM3NH
         1cQWbgjJFZGmwP0dxxVb3Rvw6jRcSWACitk36mQXg/K/u96vaHlmPihvHuujSHpfTDNk
         9kuA==
X-Forwarded-Encrypted: i=1; AL+hErGdMV6CBX3oWXBuU4pN5P3NjrCY8ysuG2StSSOvm59kKseR3WgIcQJjowASyBJq7GyHGOXOu6XARAymPAknBPad@lists.infradead.org
X-Gm-Message-State: AB4q+uF/ebtKF0RoBJKllGmI4mPKepbu2QOE+ooFezZJtzOTpNlcu8OT
	C/eCeic1sv8iQJo2k0Igs2li1akeClNZFF9d9nNPDvTem/C31p+XwZErQDGOc963EJZdKi/bgoJ
	B+1OT7WhDAGP3jCvlknbmiyGvTxPHhhtftH5qVc/xtHweHKBkLnium2wBOfF/Lt23v/TesNKjxr
	VMYg==
X-Gm-Gg: AZFdTZdamb2CYdoHQcX3+KkpI1oO0pIAA+Rp50Zh8d4MvAVt1EPeKb52yenT+pfGCuy
	AloDPqRz9S1feuZ+xYDMRDCIj6YsdqFv/LAM4SDHSTHKMvkV6nG3xR8/8RYMOKP6mwAxj4BO1dZ
	jlvVh2vXc3cUkxQ0gSiNmhObnWqzcsCJRRZvE7C6u/93XLuGU2AhXBVrmgm6m4Z3/XCOLwDIU8P
	yOuwO0yylgSDfxCOdLozGmr18LAVFC+btpOof3Nq/mpm1chYlqIVyqoA+BW1smwZjy5nWpoX5Eo
	IUaa0eCBTsOOFmOwxa5A2uFUIafV+b+29gGCDolyGiuiPlyv1LqF4hblR9Udftfo6Jr5GtGVigp
	VWHAKUMZ/M8f/0f5BL+v1OmNLctqGPiPXHNAZfSzlEt5H3HwWG9TrrAiAdds63AmYL1TdOA7m3I
	s2p9SgVHui16jEsVUZm4t1PYcIGQ==
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552367eec.29.1797939406444;
        Tue, 22 Dec 2026 03:36:46 -0800 (PST)
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552326eec.29.1797939405836;
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm35333534eec.6.2026.12.22.03.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Date: Tue, 22 Dec 2026 19:36:35 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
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
Message-ID: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a60cf cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=w0clWalz_IrJ20n4SzUA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: bJFrQyMZViEzssiG51OZI1QOPBUkdq8a
X-Proofpoint-ORIG-GUID: bJFrQyMZViEzssiG51OZI1QOPBUkdq8a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfXyJ2x8zQFGL5K
 UMmEKlb8J9jDDRw2QCerOnHzYEyp4+6y9Z/1zQuSDF5IMzbVy2ycyK+V+/ZCfl/6dBaUfoFVk3e
 cI2OgH9j0ZEqSf0Ua7aFfzNi+FNK5Z8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfX3y1L0e+RDmOD
 QuqfQWxNDKPun7fC0FJWKZMV+ShSNn2YVPV8A8siskUBMbXMNS8ECbJ3P0rP0FyRAuH/4zA25Iu
 C0sXykw8xbhWpcgDW2xSDm1ou1u33GXT1KHVb1FecL/dPmcNT7Dow19B7BauYwnkhF1j8+p73OT
 cxqQnKnjwdCZVi8jHBqRertU7aCkThIAx5kFI3Y1b2Y9E8Ly1YzlayBaQW2F58Q0d6fkXXWjlZQ
 h8SY69SeZL39HsI2wfDAdfktEoDWl4g7gHyvZoD17uvJ3uHg4r0Z/dSH80p9f/GnLVrMnCjbq61
 i+3/opDuLcU0gsSNmQqq7ntIn4nkJysxl00r0h296IsJt+Jm1PdS5LkVFa9BTYdgAEuOBfcOEPT
 BdxZ3YmoMHi6Ulg6s1GzrB1gnbhropQnuZzOdY5fCTSgdlR0LnQ3kZPZXifqP5eWmcABeF/4wM5
 rgd0RY+WaKjNxLskvRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_033649_575936_524CA7ED 
X-CRM114-Status: GOOD (  21.19  )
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

On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
> 
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. It also requires wrapper programming for
> USXGMII operation and an EEE clock vote for PCS link-up.
> 
> Add the Nord platform data, select the DW25GMAC core, describe its
> register layout and configure the ETHQOS wrapper for USXGMII. Also add
> the platform-specific loopback control needed while the MAC is being
> initialized.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Ayaan,

I've been testing this series on nord-rrd, where eth is an AQR113C
connected over USXGMII with in-band (Clause 37) signalling. That
exercises EEE, and I'm seeing a problem there.

Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
XPCS receive path breaks:

- on an idle link, the MAC counts hundreds of RX LPI enter/exit
  transitions per second (mmc_rx_lpi_tran ~42000 within a minute
  of boot)
- SR_XS_PCS_STS1 shows the receive link repeatedly dropping
  (latched-low), sometimes with the fault bit set
- traffic stops, and most boots end up with a link-local address

What I tried, on a failing boot:

- disabling MAC TX LPI (ethtool --set-eee tx-lpi off): no change
- setting LRX_EN/LTX_EN in VR_XS_PCS_EEE_MCTRL0: not reliable; it
  recovered once when written by hand, but having the driver set it
  at config time didn't prevent the failure
- clearing TX/RX_QUIET_EN in VR_XS_PCS_EEE_MCTRL0: the RX LPI
  flapping stops, but the receive link stays down and traffic
  doesn't recover
- disabling EEE so it is never negotiated (STMMAC_FLAG_EEE_DISABLE):
  10/10 boots good

Some observations that may help:

- With an external PCS, stmmac assumes every PCS-supported interface
  can carry LPI, so EEE is enabled by default on Nord.
- xpcs_config_eee() only programs the VR_MII EEE registers, which
  read as zero on Nord in this mode. VR_XS_PCS_EEE_MCTRL0 is left at
  its reset value (0x899c: LTX/LRX_EN clear, TX/RX_QUIET_EN set).

I'm not sure whether EEE over USXGMII is expected to work on this
XPCS integration, or whether it needs extra PCS/SerDes programming
(perhaps related to the "eee" clock this patch votes for). Could you
take a look?

Shawn

