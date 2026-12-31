Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29F7606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 10:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3700PkQR;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=noj0yzBj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sVgEHJ0ubq1UOAOzgE2kOjy5ZhZJf31nq1R8nrnyDRQ=; b=3700PkQR0Ya/d+
	peZFX06emT+sejYw0dsnlautsYynRo72up3IBxXwvkls5uqe0YGXkPL2DaKN5KGwMjewDBnonc+r+
	qf6GL0ZLbzidN1ekrdnEcvJochymUPkYOSxp215L2wAeAEWCFKsQoHY/RUHOox7Ag/CRVGjCUpjhJ
	hCdi7en5wwgcR+QKz+m87VCxotQ8lLvHk/A0QSoH7m43qag1Vgd0Ed4278VYyYpivGjK67bF92Br5
	MlC0+gRyCl4TprBO0Js9b3wDoG7PQgpCc+5vyP/zBy5ATL/pByCrF5y8hrLRIOHghkBKgtoyXSYCq
	FpCrJOw26KCU3cgjpaEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD13-00000007AxO-0sB7;
	Thu, 31 Dec 2026 10:04:13 +0000
Received: from st-2003e-snip6-11.eps.apple.com ([2a01:b747:3001:200::33] helo=outbound.st.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD11-00000007AwH-191f
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 10:04:12 +0000
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id 7D41718002D1;
	Thu, 31 Dec 2026 10:04:09 +0000 (UTC)
X-ICL-RepId: 01a2cb8e-9794-786e-8688-a37f2f0d563c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711450; x=1830247450; bh=sVgEHJ0ubq1UOAOzgE2kOjy5ZhZJf31nq1R8nrnyDRQ=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=noj0yzBjRA0ky6yPxlHPKCkUz4GPjg86TQ0A3zKFJymWEn4YgoTLbqHJfZGOH4o7ewrGl3eN8XZD3sA/wdTOWlUW7zCoXgZ83Z7lZaC++A0oaC86Vri5Prg/nS1i+HHnEhs1iLuJYdBVdtpWEb1x8fcolS7VACOA0lNpnAVd2y5JlhtFihB3fgiJE7B21+OEHwidZyHA1fmiSVYcpI4K5ZiipcAT6bv/WWuVQZ0cKqOwvtdSfVyFjx1cmBFHDtwwQGhFgK7hkqjj0HYTvS8pYszpijaU1DOWpObFiQjiJi8YmihfXhstz/1sc2SZ3/cjlwLSdSLBHwjbzgCQLgh8SA==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id CC81018002F5;
	Thu, 31 Dec 2026 10:04:07 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH 2/7] dt-bindings: usb: microchip,usb5744: add USB5734
Date: Thu, 31 Dec 2026 02:03:08 -0800
Message-ID: <20261231100313.16933-3-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231100313.16933-1-tingsyscl@icloud.com>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Info-Out: v=2.4 cv=ZoB4uN7G c=1 sm=1 tr=0 ts=6b362899
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=n4j2meYs4cM6Nswp5Wgl:22 a=gEfo2CItAAAA:8 a=v3ZZPjhaAAAA:8 a=zd2uoN0lAAAA:8
 a=6SONV-aOJolTZ7BmS6YA:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: wyOli7gn8XGUGek61QMbuaukCCfkHmuE
X-Proofpoint-ORIG-GUID: wyOli7gn8XGUGek61QMbuaukCCfkHmuE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX0oFb/teWD4zG
 W09MwNqxicC8gNCFXo3RJ4p14IHov355rZYwJLoN0tLHP6Rh6Au7vazyH6/8tMd+0fEFLXMfdvj
 Ths8gLmRYhzYG0+tOwMHXbKWDbInysE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX+B6ocYBPtbed
 +VAjXSo1YWSPZb1VkSKIeQhNacW274tQheLw+tXp9gyp8M/A9VFFG7NPbruxmr0oNRW3ms4XVQi
 MRbwtYJW35z7EyWnr9a22LI151m0XppSh4w/IOvulHUby2CjhXWv5Yvuz8T2KUX06EYEEY7R5pG
 VH64xIIE+wSEyTpmRPW5GuI97Bb3SSjWG3ea87C40kyQGbCjdmcDT/ISLX9quzOahwQLCBx/6Zg
 ICl62mXjpYJf5WVfCVTpCGuovO0V4SFsX0zIAKSa4KCu5WwgSh8TzqPz9EgC+OGKL80Pngg0kh/
 Y2IndplCE2Vw3GdnEteu4ACthXaQF7zUcXeIGsS4XlPOm2X7rAkA3R05nXmWqY=
X-JNJ: AAAAAAABU+akLINhp1hAspzlVTwWt4H+zK0oI6vx0rmShHtSMbc4K/d7Ia7VOA4w6gex40
 hrRC+vnTsTU9e16ypPVdNsxuVOSfQq0ImeuXgJXbGqniRNeRzJpc84hFi5RfY0pb8klPt4
 7SriCIOzeQmxpYA5n7hSGMeWW8y/hCKSskYcCryscHDw0fm6LiOVrhFcVgCALiadvC/NGm
 LUSSDUwXWPXZnYe1y8OIXfkzJCfGylFmj0zhgc0xGNzRKTvBlLKi0ubYCY/mEcij1WdNaR
 BH1Yv3GFNcFfyMndcgk02E/TmDWwCFoA9fmhmGfJmDP701X6gHW2SU38fGVrZSx1YUyejG
 3siUbNOSVYVngWWlkP4Bt1Yt8TUgQBb2IroNlRffGH68gSt+CbPnYHfoYpsX0WOQfnbgwT
 OVAx+2lFIxW0dCMPvc5Scz6If1DELs2S5DaWLiUKN/TcIEoub0kj8D6N5ZMcxKOisxt2E3
 zsvceJveCKTJfRErxhpDpu/nFCdysBss1W+KdroYvXJ2nYyyyKixCpoP6qsGHWox8buGuL
 TANtEN2BLLCgRTppJWcuVmt9F7ilg/XMKLtkhcioXDqHkdvG1fF6xks3F57DPGL2aVSs4I
 MeBB4ALtKcYlvUkShtgG5Pzq6mOX9YkgcBjYvW+GMRij+i3xUCEuRJYIaFbTop/B6Z6An4
 4IX0yeH2laVIOv51xr28sWFEyyB9P2UIai2mvqiijjDBPVZbussZDx/t7krDgcYZUKVzk6
 +ZUEe7ysQjA5+yJBZ2DODgXmt/vcMpUlK2yByO/QXxfa9/jqsELxmQi638N9snfpkkqzfj
 t4C2/fnLcLwq7ALlta5ia4j1FB2UYwp664tawbzP+XC1xtpLYUOj3hJb+WJhy5uKLx68Dp
 waZhoqQL9eU8n2SeQ9bYpzmRZIRJWQZqOiZCfqXJSacDLfnqlBl2eRIBBIqZv3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_020411_380144_4FA47E92 
X-CRM114-Status: UNSURE (   9.17  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Microchip USB5734 is a 4-port SuperSpeed/Hi-Speed USB 3.1 Gen 1 hub in
the same SmartHub family as USB5744, using USB IDs 0424:2734 (USB 2.0)
and 0424:5734 (USB 3.0) with dual 3.3V/1.2V supplies and reset control.

Document the usb424,2734 and usb424,5734 compatibles.

Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
 .../bindings/usb/microchip,usb5744.yaml         | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
index c68c04da3..4d8359372 100644
--- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
+++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
@@ -4,16 +4,15 @@
 $id: http://devicetree.org/schemas/usb/microchip,usb5744.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Microchip USB5744 4-port Hub Controller
+title: Microchip USB5734/USB5744 4-port Hub Controller
 
 description:
-  Microchip's USB5744 SmartHubTM IC is a 4 port, SuperSpeed (SS)/Hi-Speed (HS),
-  low power, low pin count configurable and fully compliant with the USB 3.1
-  Gen 1 specification. The USB5744 also supports Full Speed (FS) and Low Speed
-  (LS) USB signaling, offering complete coverage of all defined USB operating
-  speeds. The new SuperSpeed hubs operate in parallel with the USB 2.0
-  controller, so 5 Gbps SuperSpeed data transfers are not affected by slower
-  USB 2.0 traffic.
+  Microchip's USB5734 and USB5744 SmartHubTM ICs are 4-port SuperSpeed (SS)/
+  Hi-Speed (HS), low power, configurable hubs compliant with the USB 3.1 Gen 1
+  specification. They also support Full Speed (FS) and Low Speed (LS) USB
+  signaling, offering complete coverage of all defined USB operating speeds.
+  The SuperSpeed hub operates in parallel with the USB 2.0 controller, so
+  5 Gbps SuperSpeed data transfers are not affected by slower USB 2.0 traffic.
 
 maintainers:
   - Michal Simek <michal.simek@amd.com>
@@ -22,6 +21,8 @@ maintainers:
 properties:
   compatible:
     enum:
+      - usb424,2734
+      - usb424,5734
       - usb424,2744
       - usb424,5744
       - microchip,usb5744
-- 
2.47.3


