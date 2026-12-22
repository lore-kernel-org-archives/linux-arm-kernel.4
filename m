Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0263F606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lj0fpY3Z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMw50irs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EgEFNPxb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=; b=lj0fpY3ZqjxNkn
	M5WRKlucpDBgZkiqM2Cn4IGsEqn+SRTuXngPQCWbfkaCc4slprjI7t59/GyE3eST1ZyjwQ4IUJ9b2
	wpuYJcmDVUOyEpo9fnEZPnrfXVkhmKVXYD0EEw83NPDSPqL9pPg39SEoI0Qd1noL4whTstU+VhwC8
	zOcjaQtuIT4TfyGiwBuULUGg+gp/ChxGY3p0VECWr0dcxrXoEL66bXA3CMh0VpRvc1FC3ewOpqmsf
	nvZfUk6Ij5H68mifZg3mj8jVghcZhGYUAbhf+wVIm3Gg+Ghfda5EBZEydoXG56cTesaCbaJuowTkS
	u+yo0cFHWCRlIHUnnj2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Z0-0000000BDF5-3eq7;
	Tue, 22 Dec 2026 17:22:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Ym-0000000BD3T-3HaV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:22:13 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH40U74084773
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:22:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=; b=AMw50irs2o9tj1PW
	zy6jK2xWjlbK4YdI5BGQNvkQVOXoDPsA/lvxCfdkTKNhL3Cs2njMkzZONSRpfYkD
	UPDaLcOJDZgvJKrYzXoyVRV3R/O6WBYKZuQrjz2cxphScJW0SQN0R5H70OoFKnfM
	hd8WEhftEF+rmwrdZXAPl6CjE7t/WeeoZLTH1rgBOLWw3Cx9GSbZJ0cDlL//CDXt
	LOPz+3W6qYWQ1YlgTnslJFWRQBd3X76z+jNveUHE276g+GWMULtynRISpRCKil8d
	bpSt37GaFjrhNs4LiPuOVw8C0b2iOVe/GoC0G1rDrxeM3qwX0aXKml5qAzp6q0Ku
	R8sUcA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj29amrk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:21:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so1012566a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960119; x=1798564919; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
        b=EgEFNPxbpbYOJoT3eI0H6svOzTUEv96Aoy9IzERKKbuXYBPewTz5VpWDyIipyESvFS
         my2vniPv5KhU8bzZaL+n0TGBXLWJDpUF59It4cupC1ex+8eFxxnRnO6ZP/nLZli65/qn
         5tDYJ++xXZ/coGf8zi2bBE43+X5cxEoSGSkQfSMxfQm8w2c7/8LCBp6hvYzpHsoBblEe
         Dmm9fWCvVOjTQ9D3ZzfLUrUDRNu54RWZ1fz9r1vU1JWKOSlqMCSannRDWiUnhdcqVJRr
         bz0fYBb1d58OXpT+HkRryPissvVciPJKQsVWBtXxrbl/PelA/KclcIs495Yxjev4d5ov
         y4oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960119; x=1798564919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
        b=LaMbT9SStHpCcckx45rW8U79v6o21PrUpKFIvgMV4BhNRc37HwoMY4vc3ALDyjgR1A
         gGA5ZIm/fwi0F+SJ3ZSqU4jM8J9HsHtLav+hcOAhHsxd1Jodk/SeTOib8zj3LJmLmTKA
         yOlPIoCkKamq9T0jQ1erRWje0amQd4w7Zyuj9iMhxqRWdJ+KP1bS65RiqqgVLcUe1vIC
         UNjbfzoIDXNzqWOmaCuS6i8ALrNolwGmzt5wo7J4zUWVZ8OznwGWEjHXAT4/6HSipi+1
         mWI64TIPWGZuCX3jHpRnfAyjWOBYWizifJiKYPLsTBnuMkaJePoa02PCj/kx59EbVDFJ
         J6oA==
X-Forwarded-Encrypted: i=1; AL+hErEUCgytQAYTLY6sT7uTuaKJGBDUtHaofMvz78fBIHvSxJzp7PaV1gkoN5+e6xyGvQQXvVMzkHs0G8O3rTok9Ps+@lists.infradead.org
X-Gm-Message-State: AB4q+uG3qeyCEzw3r5Rhln+ySyNX5WWG/JQQXCmOs5vKzdvOoxxj1dJk
	5c9QW5oD1tDi6akT8Z9wwT3DK9zv5icP/PWV0GMFK+x48vuuV8nxTwm6bpiQs8NW7CFaJaDc7rG
	6Ht0VFDgTP050TDFaHS6USAliEmLG4L7EttSpQQpW9tnlngOxLQNpUhVwl8XWnMjPWdgVWO+tL6
	eDYQ==
X-Gm-Gg: AZFdTZfMmmYuJvHaBuNC8uvXXzNOWhaSObF78aFW9ajyrji17JyoLH3IcpZOYfeeofk
	bKuwwOG4MqRDMvXTOJGTV9x7ZtqciW+GZL9E+2CvpZ2FaGJUDMpeBv9JT14iwhBvXpgETi05ecM
	xYOFY4WyiZaEo5F5/X3rGXgp6lTHA5T3kNmp3GcJPzoWRIu0D52iqJ+MpgrBpFx0+o/Fu5Fc4Zz
	9gEXJShauE7HYAPZMyjS3FPglpdN57Z7rB81oCjGVjSyDiBrbQLIVoDElPEVv2T1WQz0YUOIRjb
	ZWK9xk+8SdIS7uC4Sa+hJRHs3dseEeQLOi9FrhtSMyH4G0HkF712m2/luK2D9a8SkNwTGhejZyW
	aJlbV7h/a5hBRczK+X3Y/+6N0NB/tv1p0HArarLVE53N4u+DM/l3rbclU98gAVTBYSe5mG10QrQ
	VQU6ggHMvdfcW5Kw==
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr1667112a91.6.1797960118776;
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr1667097a91.6.1797960118278;
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:54 +0530
Subject: [PATCH RFC net-next v2 08/11] dt-bindings: net: qcom,ethqos: Add
 Qualcomm Nord ETHQOS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-8-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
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
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2969;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+xUxPl2TmcXASr0+aXImOZlCS9ZSQHh+haNjcgacdEY=;
 b=JRvsqheffP/IMsKAijuG7JnVrRQO/1wbMYZs6g7Y0A3FTrv/d+L50zeo0O5iFrnSYdUE6Ngc5
 fmsgTqpmM7LCPwcLwF7e69+f8DMBfDZzMPmPThU/SDlylx+C+blOLYV
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX6RywFglcgqRM
 DSMTSC5Q+X2XKDQ7GKS8laIPwoX1VrklxEmacAtaaS6ex5jpcRoHc9aXQosUgGxv20htcloWk9/
 EVd3HlNm2saTobyHpKck3CleXOwe3LU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXzPGZBSyMJo3z
 X5FjPEa17LgOMGIWL+fKzwNvPTGi0wxmTf2QMQ6PhIPyt7w/jVoxmftgF3oDWm4Ifa0lbY7KxWo
 qmLecVmIYmVAewLTsajijasvOTyQ4CjypJe4Cc0uJjp636i/Yh5Xp3GcfckfiS6iIkQuiwp24Kc
 ea9b1DxsvZ5AKgqjKf9jJYBSXCa4Va4ko+nNoAcnzQfX+SYcK3xzJQ38iq1J6IqRjctqQSj5/EU
 TWwGpupNO5uYcyqmADhunatS0YA9m5qPTSVLLWpOBnaHIvvI/piimJMFDpeVu5/LMhoPFYmqIzL
 HshfjdMS4zqRoXttHLk2L/IXNRA7jTy9wh2CawhdOm2m+9WqRgXNQvLf+3fAxyN19O34XOZbZXt
 s2UqNrWwxdY3rXszd/TW5pmUuVOr4fLzTM5ucETK61wrgtcuZeLtB6jZjKNj75yHZc03cmBIhNh
 AdWHZxtP7q1DnSLvO2A==
X-Proofpoint-ORIG-GUID: DtSzhltBT3DYlgeC23qLIM3h1SBhhXo2
X-Proofpoint-GUID: DtSzhltBT3DYlgeC23qLIM3h1SBhhXo2
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2ab1b7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=6l9qC5-sOkY32VlyV3sA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092200_984852_13FF5FF5 
X-CRM114-Status: GOOD (  15.09  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe Nord with its own compatible, the common four-clock model using
phyaux, an external PCS, an Ethernet SerDes and a power domain.

Nord routes Ethernet DMA traffic through ten distinct SMMU stream IDs
per controller, which the board description enumerates separately.
Restrict supplied IOMMU lists to those ten entries while preserving the
one-entry limit on older Qualcomm integrations. Update the common
Synopsys compatible and TSO handling.

Nord ETHQOS is not backwards compatible with any existing IP, so add it
as a unique entry.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/net/qcom,ethqos.yaml       | 28 +++++++++++++++++++++-
 .../devicetree/bindings/net/snps,dwmac.yaml        |  2 ++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
index ef520f810577..03bbb7922d0f 100644
--- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
@@ -17,6 +17,30 @@ description:
 allOf:
   - $ref: snps,dwmac.yaml#
 
+  - if:
+      properties:
+        compatible:
+          const: qcom,nord-ethqos
+    then:
+      properties:
+        clock-names:
+          contains:
+            const: phyaux
+        phys:
+          maxItems: 1
+        iommus:
+          minItems: 10
+          maxItems: 10
+      required:
+        - pcs-handle
+        - phys
+        - phy-names
+        - power-domains
+    else:
+      properties:
+        iommus:
+          maxItems: 1
+
 properties:
   compatible:
     oneOf:
@@ -29,6 +53,7 @@ properties:
               - qcom,qcs8300-ethqos
           - const: qcom,sa8775p-ethqos
       - enum:
+          - qcom,nord-ethqos
           - qcom,qcs404-ethqos
           - qcom,sa8775p-ethqos
           - qcom,sc8280xp-ethqos
@@ -69,7 +94,8 @@ properties:
           - phyaux
 
   iommus:
-    maxItems: 1
+    minItems: 1
+    maxItems: 10
 
   dma-coherent: true
 
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 619c389d8838..15f7bc2405a6 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -72,6 +72,7 @@ properties:
         - loongson,ls7a-dwmac
         - nuvoton,ma35d1-dwmac
         - nxp,s32g2-dwmac
+        - qcom,nord-ethqos
         - qcom,qcs404-ethqos
         - qcom,sa8255p-ethqos
         - qcom,sa8775p-ethqos
@@ -566,6 +567,7 @@ allOf:
                 - ingenic,x1600-mac
                 - ingenic,x1830-mac
                 - ingenic,x2000-mac
+                - qcom,nord-ethqos
                 - qcom,qcs404-ethqos
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos

-- 
2.34.1


