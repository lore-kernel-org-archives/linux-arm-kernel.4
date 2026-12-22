Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFA2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qqhQykB8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fAhrUgKA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hMxbg5Oc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tlbx0QDICTEEDFn5R5OlFxJhk694kaFxFZZ/4GbO1h0=; b=qqhQykB8lHPLCkhRrybkuhOkyp
	zwDbfOTre5LvClgWeGyRVP2W3i2M8NFRe6zQWlsilyN9Mdv19CapIzb3EI3QOta1Wtxg1zdDWjDIt
	XZcedJcJFMLFRKbIS2CW93VH0w1AxneHMw/y50Xb4gNq41kbs9bpIv37sVoKUrgIUU9lQ6qHSODy0
	AodCIvNn/aLfrfoXQWOz1MUipMIakaW1xH21iKM7T2XVk7wByRkIl0Qi1GDZNQL/EBmKx5N6/x+Jr
	RrN2yUQvzthvn2/YaID5ZxyEIWpvYnlILWlCoJ6kshIOK6GPoggZb6FGGjl2eP/h4PiGgTAvZV8FH
	vRCs/JPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dJ-0000000AvQE-0nFQ;
	Tue, 22 Dec 2026 15:18:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dF-0000000AvOK-29mi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:18:31 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELd8D4014840
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tlbx0QDICTEEDFn5R5OlFx
	Jhk694kaFxFZZ/4GbO1h0=; b=fAhrUgKAUJjuMwEEZw0nkP8/1oBIdzGVY3WBhO
	tyHRpP+eW5ljx7yNQhWzTP1L5ZhPI/q0de0vnFexxtIb8P0Owjs2UapuuEPfHGBr
	e0rclGz86KJz5Vfendrlecxp2uKQdKU7rhu458SvvLt0YTIwXhCgFRzAaGZUMV1z
	f4iqnrncfAJ6REDwZLQHyHUbCiJ/IppeTAt5suBNkjtXIhuO8vS48NI3WzBi2MBM
	97QSM6mwjhb+Nwm2vSkVbXwI84fmj1Sq9c7vyrLUWeTC0gOPwf1nhWgoLs4zNphd
	QkLpxxmk1Qa3te35Wh4eXi+Fq2MBYdrl5FLtMPpmkq226vbg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww10sa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95446817e16so172423385a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952707; x=1798557507; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tlbx0QDICTEEDFn5R5OlFxJhk694kaFxFZZ/4GbO1h0=;
        b=hMxbg5OcNPM4ZEGF8AsAUGp45mj5YERXugCSI8bJefJYjV11q+eoeYiCAbLNYnWtHK
         Prq2lbKKqFUp+VdsluGZksp6rD5w9vStTswUN9R4Uier/3qon3YSYCOu50O+Uj0xkYFH
         Jf8L4NhZ+TZicK//wLRNUu2P+IRf/e0fQk9lrzkIqqTZ6WQW7v1hjPGn/hluR/stPZu9
         HZPzrlu5DF4xqR924T0NwWOfBll1ms8L4+nZTmwyb+Lh37KK5yETWy016/CN28nimZdc
         ltwCz9GSJeqJ5A9736qQOdfOm4X5MsE+7Iu+mnjU2yfAhgVPoKuyvYbhUgtH0dW/llzk
         KJjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952707; x=1798557507;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tlbx0QDICTEEDFn5R5OlFxJhk694kaFxFZZ/4GbO1h0=;
        b=JCYdwDR2xMW238iphP7YJZWWRc1fo2iCgioVPm5Ocr6AtHhoIP3Jc0zL4WCa/u3dod
         1Oe+XSM2pIET+ZWMRCPlL1QWJ46DPW9AszRhxISp4tze6cBQd4fLJH5Op81XOYDHeEFl
         tEC4LGYrISxViK04YTk8r2l4SrBkMsGfr6YHRttbZowqYAsNlSQ4aNDy5NAk3km/UatD
         2hH/5w8er8bmbxU+lVaomt0d1rZhllhCIO8PeZviT65R3UvvMYfb01i2Ysr76gfxIZUm
         B6FeiXdjCbk6uGfm1ojSje54eHBhUI05kOG0dKpqENZJd4bg1lGTu8F86opFX8xqroP2
         aibg==
X-Forwarded-Encrypted: i=1; AL+hErGYWioBbsLHwkMak0VNp0B8BoQqsL16a5CC/qRYTm1/YvL1lkM6Lc25bcmJBioVv+OkqRCY/Oa6hWzB+uIQ1Sci@lists.infradead.org
X-Gm-Message-State: AB4q+uEJ6u00jEMIb5tdIIPZR0wQ0H5hAv4GgsNFKEgRQVof5kbGnlvA
	Y1yaSjY7k6r3bYNKYpjItm0q/D7OLrREjqLHzxkZCTtXu+2kpjHh7ZOMleyyV1mxwIqr5ky2auv
	giA2xH0BA2GtUlp6OmUtpPbR2jsXIxi05O4BZgL1qyajBvpNGXpFso8EDSDTAH/NO3DHwy0QoF9
	B77w==
X-Gm-Gg: AZFdTZemuMZ1yBV3teF9b/75Ibhbk050p4mQw/jXhaLP7i+B1R0sNIoOujB5I3pec8V
	Lyu0FT7zUpXZhUsa4HglkH6z2v0heO+mTWaHY6m6kUdBT204Mng3VfVObVbKDrfjBmJjN18b1Ex
	kBvVsIwDtXULQqIl1Uu5czi8fFS50Cx/I5ENUQc4LSO4N83CQOmYgUBicfCNnWzbDJvf/WImque
	dhj13Jh84grdvKKSfEtSGKIO6QKoiGYBNvokFcVBEyu06TY4f/lXqQkMD5oP7/kvjBkF80e7jaV
	Ifdfxpef7xher1SkI4jILvVhxy7QJ37Du4s6wKRGfn4flGDu0WIeUr7FMVX85UZ5izBszdTwbVW
	BIsIJNgWR46XkqC04UASmX+OawzoAQqHJ1ZR6I3DsuzAfPSAGbDsqNImv/s+i0GWThyhjQ5qeit
	6VOHVTuQ==
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id af79cd13be357-9562b3666bbmr397086385a.29.1797952707038;
        Tue, 22 Dec 2026 07:18:27 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id af79cd13be357-9562b3666bbmr397080385a.29.1797952706583;
        Tue, 22 Dec 2026 07:18:26 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f293esm252327266b.33.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 0/5] clk: samsung: Number of clocks cleanup
Date: Tue, 22 Dec 2026 16:18:12 +0100
Message-Id: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBBEf4X07JK2Rg+e/A/DYdsuUIVWu0A0h
 H+3xbuXSV4yM28VTMkTi0u1ikSLZx9DBn2ohO0xdATeZRZa6rPSWoEdHsA48hw6CKkgAxqySrm
 TbtGJvHwmav17f701P+bZ3MlO5ao0es9TTJ9du6jS+29YFEhwiEa2qI4S5TUy168ZBxvHsc4hm
 m3bvrUPqZ7PAAAA
X-Change-ID: 20261221-clk-samsung-nr-clks-abec11d52fad
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1417;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=A3STqU++0ccyPdd1AWCqHIu2kP1b5kJ9tw3Xuc5LGUE=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS5+4D4aRcccpDaBtDkRBvmxnzc7eQRCxEzs
 2qXKKMzWzaJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUuQAKCRDBN2bmhouD
 1/VlD/9ojJ4zvqPa1WOtAgEfx1s16X304PEe2uzLpPBGhBAIduYUM2EjKT6M2VOrTdUsSqDSYRF
 Fr9qXFjmaMh106U7J4hNZHNDPpvm7e/0/3sGdDQV29KzbesTFQFOyC1gt/Cvkczz5JJC+CRl3YI
 fLvu0sr0ktB8vxsT4oI21j6NOA/+srsyDyFSbg00TatK4BaY4hw+cmCj9O4OMHwcchGOM56Sjht
 JvCjP9Wl3ZD2xhAKO0z3jmREnUhJwWiP6E61Os3gqSwuOHCh3b5vcYE+kv6OLWJlanEklpdF8DK
 5XbXnOgYY85FlfaJE6g+JLB/EGVLwdTjKO9KLjAbVSUAWOXGKzl6TbAI4T8Vq8z/NHHK6RNx76V
 rHxc2oPygcZjhF/IAkBZmwdlduzTlbCDZoyTuOj1aY/oY6omIlN+G4JC+VcRGUdz1uxqWIMDCOa
 248x+8nThEDRJmoOKP7skEqk5aOyE556jIqntwao9DvLYcqltBL3H+bK/lrKYugGkUks8tJbHAM
 NScdpBwjcQORWnpQd9pYJ38AJJ66M7BlHOqw6+vCiZw1aGxoOamb8DGj2tJUIXkIlCD2iLgLPPu
 PJJrkw37SILP60cBAewJUVi+A9R+zwWfz7bk7ULhfRvZphTMoxS0UFV8C+f8BKeLX4Uz2i8ytjS
 8ay7Y7XV3RncBEQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a94c3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=29QTWz7hvof5zbArKk8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: YGrC5H3WQNo1Sca48gRHEA48RY4DsbFp
X-Proofpoint-ORIG-GUID: YGrC5H3WQNo1Sca48gRHEA48RY4DsbFp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX1bO37OXQRYYV
 8rSPcas4NAZDTLuKA3/FI9XdOzBXAUa2PzltqDh8gROh8cdLFtHtxZh9liWeicL6CooNZZPUNoU
 GoWcqPrBbi4mMBR69+NfEfwl/CGK8XY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX0sQTbu2wteKw
 tQLIE5OS9Fvb9XzWqN3d75ipg9dZPZvFuZdsFat4xZBQ4DPm+PAeCBs2YRnyVHYUY0jwN1/ust2
 +X/Ln8IFs5laz3ZuSqkK3R5wHctmMuDFJe4ntKT8BG+WnYZeJAd3os8fADRJGhMJDsg15YFdF6g
 owXphZK4e4hrZtBMlR42aDgz9m1AyZNSHKotLBYtcFQs5OABukyv9BRYh7Kt4+9TnKD8qUiQlEX
 pCdetveajXpDtouTml9aCRvPiDaRPDOj4BX9nvsbp2vRegibGIgkuAJzlCPSFuxa7IDLLIzlSuD
 /nsf7DsCDy9aOVdxiTrp/zCbsTUgC55PUbYLH8smRzrUHxEkMCQV1n0gHQxK8JirZ3WITsgB7aD
 p2qTMOv7Z3Ok4NezNCxyl9HHZ5M3hZXBDdOe5nan0hZprDCzFN0Dz8rbtrDjokgz6tMC0nyfqQX
 9CilZseSLo1OcpCaNjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_071829_683952_31D29EC6 
X-CRM114-Status: GOOD (  12.80  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v2:
- Split bindings clock nr removal patch into two
- Tags
- Link to v1: https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

I removed from the bindings all defines for number of clocks, but
apparently not everywhere. Few left-overs.

Best regards,
Krzysztof

---
Krzysztof Kozlowski (5):
      clk: samsung: exynos7: Do not define number of clocks in bindings
      clk: samsung: exynos7870: Do not define number of clocks in bindings
      dt-bindings: clock: samsung,exynos7-clk: Remove define with number of clocks
      dt-bindings: clock: samsung,exynos7870-cmu: Remove define with number of clocks
      dt-bindings: clock: exynos850: Remove unused DPU_NR_CLK

 drivers/clk/samsung/clk-exynos7.c                  | 35 +++++++++++++++-------
 drivers/clk/samsung/clk-exynos7870.c               | 23 +++++++++-----
 include/dt-bindings/clock/exynos7-clk.h            | 12 +-------
 include/dt-bindings/clock/exynos850.h              |  1 -
 include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -----
 5 files changed, 41 insertions(+), 37 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261221-clk-samsung-nr-clks-abec11d52fad

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>


