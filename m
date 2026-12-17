Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BE6606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XRz4lL9w;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAbOci2R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P2feGhpF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=; b=XRz4lL9wcqkBVW6QZ1YaR9NmOA
	1KVIeuG/sZRo8X91BRmxq3b/lkj/MAYL5qClheQ7/E9BYpIVJ5bQbZ0dsMPhin3hDiiB4E/XGDJNR
	2XZrFBNDqJXmqjBh1D1cWy0EG/Nj1SXiq9S1LERY0af29oAJltBY16UnfOP2/jXjplSj9xLVfGwt3
	26rxn7Qkry8qwdhPd7Oo3yOTI0Zn85jWAQD1ZQIWl0O/ejaR9a43//j4shOiKjSiLHZRmsULL1g2g
	VZfwAAKngM6KyOHH+VAyJPQwYKUID/8Os5QlOPdoqKh9N7SsbG1Vac7ZdnRlKvwerEaHJPDJvaCPY
	UOHbb7mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5CC-0000000FsHH-3a9c;
	Thu, 17 Dec 2026 06:42:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5C9-0000000FsGC-3spB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 06:42:31 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bXSG3029133
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:42:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9q7oc+1RkrLFopK155+sMwig
	WSAN8lZTwWxRyGMh24c=; b=AAbOci2R1027bxU72PXvB4QsRcsR+Mb6zhZxXz/A
	VTiVzLqpdmxjqWDARsCSA8lN5u+CsYFoeSa3by8R1IP4i+pHkBZKcZ/jnwhV2D03
	LohRBLDxRDSsQNyXACC4EztowteShcCGO3XiBiO7UzrHc3h3xulxRWcGJggBjnTA
	p6rC95uK14TWXAFjCKdDwGJSq9DNFsqsDJ6wlV8V6AcQz26woPs3V4JVWjMPK7L4
	IQZP1YUjjlPZCg2adFJ3RUDD41i1hW0g2eo9zh+vWaV7pzhD3uJWe0Qgbr/OQ6tr
	KWuS9NRVeIHnka3TIlCp5Mjd/US1AF+PSfqA8VrZrRNb9Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cahyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:42:28 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso389393a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 22:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489748; x=1798094548; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=P2feGhpF77v9sqtL0KYEucwFyHApq35CsvrsW87WhxmM4JgEUrdpBfbVhrdV16MZQL
         nQQWFy0nBjJ5tud+SvpAzFgFpOwWoui55aegaZSNhkds3Z+b5+P5v64PJnNkX7/J4qNH
         +XcOrhE26RmQA9Ky7Ww+wxZeL2cHo4h3ZvKtGwv/uWck+Wvacl/kez6zuTPOvra159kE
         GepY2owjKzOkqR/H42uvI7dhXmaERkBtey439ABvjpKD3LNlmSGG2f2p4McWh/Q2bFVz
         2VTHOoIyZ+jMwFqqf4JDEg4o6XFshBRFbi1m0AnMGhwMS7biZgNvtCf2ORKB4UzsoSH6
         XSEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489748; x=1798094548;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=Nj3KxQBTFdhVku4jIEJ8Nk7k6WBo9uXYMARx19o71xANgGeDdwgMuAG+nh7rGslPBI
         WJepEiODW1EI8JqKUAWnlIjQNPWMIOjoEfH1s3Y6sEZEMebqjC9LNI6p3x8kF8cVqcGo
         sXqjeZi4rMMUTQmP5UHk6/ICOdSI/Rhnqyik/6Vbo9qa89jN4hWWmCcrxOoAE+A/acv6
         r1/hqlA8DdTWb0v7Gl9X/5i91FNOBycPoea6G2BQxPzMC6Rpj5lFJiejSOWV9KX7PofG
         KeXN/BwJYr12CGJzhBEnOTTb16rb4nf6oPRAx/QuHkVDHK55CIL86VLzJVMUeDVKDQSp
         U6rQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ2QHnQOAPHf1budFbqWA5qYeL9+lGoa62KYhG5Gjp9vP2YD7awXoBgjMe5TjuJvv6rw/u2pyPt88yrx+PqtqH@lists.infradead.org
X-Gm-Message-State: AB4q+uHjUBgxRrjXnU8KOXMkdjmXP73nU808e2bmOG+9m6HtGsXyAArC
	r+PtvRq6MIxlqxFbnGUbU8GGRzXptH9uFBEaPFKWPtXNaiEK+B6lydAzZkcJ++h5FHwTfHulg/a
	g2cZ5kA0h2uYgVREocR8Ra10KHAPdZQlcZDKOP0HNLYQFohBmFtlyXwG1AWP/v44iTzauXLf4ar
	tCkA==
X-Gm-Gg: AZFdTZdBY+QRLZrq6WgwGBcU63fR86xjcBOKyfAqLVkd4+YlS9v+TrC+SoEsg41KFd5
	Z19kSULjHUExSEkBv7SD1tj00e8VwBBoR3LQvVNhDNUUOUNdsIgF9IHYciyMYRkXsmFtD+Vxkqe
	PdNSgNjQw/kyCmsfW3JRG7alyIC8sczuFXCi6FtiiICoc+OhgnhipOqaCZo48XdhhiWbltdjBEM
	lFRRYsu9xTyvWmj6XiNt3cfjasLHww+0/yth4q2b8ZlH9ZxLo6LkUWDRLPTm82wQDkpNK4uH5cg
	gmvlTnzJ0jg7KOR2knbL8v091axXrGKc0aoqqIJfFjUQt7NhTskpWYq90bZWdGuR68rq8AlkNn+
	AMjrbHv0CVFYI1iyCuWLRfm8Ge50FMtAi40+N9jvJ1Bxhb9SCLQgA0zIar00FWqVX+MB13u/bYg
	==
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636304a91.6.1797489747144;
        Wed, 16 Dec 2026 22:42:27 -0800 (PST)
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636266a91.6.1797489746583;
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm14555464a91.15.2026.12.16.22.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Date: Thu, 17 Dec 2026 12:12:16 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <ayOESFhBoDzuULDw@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
 <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
X-Proofpoint-GUID: 7a_KFvpq_HQjeQHav7jA7fqQuuxXc-bo
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b238454 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=2_h2fYecv1F4Ojg9QoMA:9 a=CjuIK1q_8ugA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX9H3VDfqw1gEr
 RZQUHvUOH1VBd1MztwuFg/Zx2vWVgDfMI+pDFL2srBshb0E40MzrlL0/sXwwVSstQKFMhl9Ppgi
 XjDs44bZ4drbFFPcqZnrKxDyjrLduzg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX+pe+KASrTqmk
 305iIwtsi/gKphacT7UlGVaXBqJbfne/tTdYiWjBK+hsap8hK3z/4rF/Whc/oVaWEjhZCnmixuQ
 zf7NSdhn7bzOydohX1rVtiC6OQ/V+ECHs8C70IH/0vH7mazBOeURmx3PiGVtJvs9a4SnTJs9BXi
 Ml+Rxz4wEmgqncTQWYVJnrUqF6v4moMfpCSVl2k816AkqV3y88qqK9WWDmV74c/w2hldZ5RtvGe
 G0EZRtScHxPQN5u9zClXdfaxsED8olC3jrrn9YtOEWrmWXORbsH5DNZcNwJC8bkLoVB7mdM9BXT
 9KUFqwzWmWTrFGO/Z4fpSDj71xKKzGAPB/Rkk7+h3YOUr90PJNnKHg8mLLLuhdiqtnDw+aZDv33
 W6JStC3UWbOJfOOgT+iRpdFo0RFj+SiFayO+ba25/fG/MmIfCMXHFn5n0eKnPBuV2CDyk1WmafW
 d7P7yuKAE321O+mJkyw==
X-Proofpoint-ORIG-GUID: 7a_KFvpq_HQjeQHav7jA7fqQuuxXc-bo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_224230_598784_3CF8E123 
X-CRM114-Status: GOOD (  23.22  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:18:06PM +0100, Andrew Lunn wrote:
> On Mon, Dec 14, 2026 at 08:23:12PM +0530, Mohd Ayaan Anwar wrote:
> > When "rgmii-id" is selected the PHY supplies both TX and RX delays, so
> > the MAC must not add its own. The driver currently falls through to the
> > generic DLL initialisation path which programs it to add a delay.
> 
> This is only part of the story.
> 
> "rgmii-rx" and "rgmii-tx" mean the PCB provides some of the delays,
> and the MAC/PHY combination needs to provide the other deal. "rgmii"
> means the PCB provides both delays, and so the MAC/PHY should not
> provide any delays.
> 
> > +	if (!ethqos->data->phy_managed_delays ||
> > +	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID ||
> 
> So this is not fully correct. The value of ethqos->phy_mode should not
> matter. Just don't do delays at all if phy_managed_delays is true,
> pass ethqos->phy_mode as is to the PHY and it should do the correct
> thing.
> 

My bad, I got too tunnel-visioned on ensuring that all boards use
rgmii-id with PHY-managed delays going forward. I will do what you
suggested and just check phy_managed_delays to determine if the MAC
should be in no-MAC-delay mode.

This also means that I will probably remove the following warning (based
on a Sashiko suggestion) in the next version:

+	if (data->phy_managed_delays &&
+	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
+		dev_warn(dev, "Only rgmii-id is supported with
PHY-managed delays; configured %s\n",
+			 phy_modes(ethqos->phy_mode));
+

	Ayaan

