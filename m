Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BF3606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P1ccN0Iu;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=oRVF0kJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0qos7ceKqKH+KW/I7Ewbsi65nUiM85cBqMmt3umB+1k=; b=P1ccN0IurTq8tnsHHYwQPGfs5z
	sl2pCUUsU+3A8oeETdDsZ8KlYg1tX2z1WpN7zzbiar1XuNjU+AMimimGWgjGI9XsEHJTeHIkxxcA9
	vICcFt1KJ/wK2777Wfy1MiUERSjzeEspGRVsyfLD3HXs9E6/R0t2jen82G6pdHb3+n+mfgZVX4wOF
	QZLEJFeLYllSQ88ptG9+tkv+TxDcIpeD/H7Dd4KaFhMAE5gQQMdore3JWHLcHO5SS8KHa09Eakxpf
	TJeEV6+x142Wdg8cP3iz/TM6WzVNMKQTcepc97vItw2DMoNEzM9UXFwLu3sXi8BKQZ3weqjp4sGXh
	3D9Y+kEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQWB-00000001Eih-0Sr4;
	Sat, 28 Nov 2026 22:03:39 +0000
Received: from qs-2001f-snip6-11.eps.apple.com ([2a01:b747:3006:201::3f] helo=outbound.qs.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQVF-00000001Dyv-3QHr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:02:45 +0000
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id 0C01D18001F3;
	Sat, 28 Nov 2026 22:02:30 +0000 (UTC)
X-ICL-RepId: 01a2242e-688e-78b8-a438-b35ce72aee3f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903360; x=1827439360; bh=0qos7ceKqKH+KW/I7Ewbsi65nUiM85cBqMmt3umB+1k=; h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:x-icloud-hme; b=oRVF0kJ8diMPx1zOIeMkS2I4ohCA2DfGDMCMSnBVyHuYuyWagIgNWNjqlNe7biTuXLeB7CStkoX4lLnD32rsFBS6cEughPWE30Nm8ioJHDPwAQAZcphzQ3Bl0PfakQPoYw+XnwBsebxeBBPNjI9ERqgYagQbwk/jK/GV7j+Fxyp8rAymnFd7k3zV/JLbd9ZfvJwZyQ7ZCfs+muLlCQAvNZCzfozuAZ4tcNFc+iPb0gTP6AMX8d7ZiNiKj+v85XJgCjyYmM012ghK+2xTc8GpUnYG3M3a7+0TDBP1zNugKhJl53m23UmT9z9Vl3M1O14+feb7inSnPBc434nz1nr9GA==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 08A421800207;
	Sat, 28 Nov 2026 22:02:27 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Subject: [PATCH v4 00/17] media: apple: add avd driver
Date: Sat, 28 Nov 2026 23:02:19 +0100
Message-Id: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XNSw6CMBgE4KuYrq3pu8WV9zAuSvsjNQqGQqMh3
 N0C0WhcTjLfzIgidAEi2m9G1EEKMbRNDmK7Qa62zRlw8DkjRpgiBdXYJo81gBRalEIZh3Lz3kE
 VHsvK8bTmOJQXcP1M50YdYt92z+Um0bn3XjTLYqKYYFEUWhecVkLKQ3DXdvA7197QPJnYF2JqR
 SwjcFCCslwJA3+IfxAljKyIZ2SkK61llElvftA0TS/zpsB7EwEAAA==
X-Change-ID: 20260917-avd-7ee5474b468c
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Xiaoyong Lu <xiaoyong.lu@mediatek.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfXxxKnp/E312hy
 KUxbKLcLIX8dBqVVpTt31z7u9Ug5Ouixd4r/R+KPtNO0eeanoTD0SJXzOj1bkbJKPdjrPxN86gn
 gkVvObekIt0zgauNHCt7iPPk6PjPZMI=
X-Authority-Info-Out: v=2.4 cv=LsgHWXdc c=1 sm=1 tr=0 ts=6b0b4f7e
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=DklAH-oqaN1iciwkUFA5:22 a=NEAV23lmAAAA:8
 a=bC-a23v3AAAA:8 a=v3ZZPjhaAAAA:8 a=VwQbUJbxAAAA:8 a=dOLNmq4gAAAA:8
 a=JfrnYn6hAAAA:8 a=heJNy-4494lu-r3jR4IA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=_m6CO-mWuQdSFutSHjXj:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: X7A6IcB4ScH6f-N4CGIHpddX9FWc26F2
X-Proofpoint-ORIG-GUID: X7A6IcB4ScH6f-N4CGIHpddX9FWc26F2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX5ijDGx+CbK33
 RIoOF+Fp1pS7SJyhvSG3lfnvBlTeIIQuO/7XvP96n+C+Oi9JDcz6XshgjN+xMZQjfnBEHLyVTS8
 XfMjk4jzxy8m0tVlxPI9BhQ8ivqjajKIoXFjIpOLsm3CIW/yLgGtEl8iH1xy8qjO5U4dCrE0WGC
 FuaegW6qywD1wPN71I21sh6EYSBAkXQVyE3qe+b0VUblV7k/LGZmvdJ3ro8j7LDI8L8/lc3KBbg
 xx+2m2nEdAgdQovijVcO7w+zqwOBIjLYVW20VYz/FlCa7kCCAsw+tuSr18qObGbsykKjNMnJFFq
 /SJ6z7C9jTnAx0yk44EY27+xbWUkAXLUly2uL4vR+vkN8thLV+FmK0U+sS7klw=
X-JNJ: AAAAAAABNvB4wW9C9AlHAhTEWb/KyN1DRCy2pcqM2JnuV3QglpegDAHwCdsK2fTLwIKHKL
 T4XN87+Iv+G8H3yxavOMnjTGaqjqipbICYywAtP9CdXB9Tp4QQXb+ryvsdw8hqMOQMPQb3
 L1WAixC3/J4PYo8CPRaP/quYMTZComUZIh7yzPo5FkLcxUyM1CkTWyNsdMKEGDZZYwEj4a
 Tbr95koLBwwxXpr1NpG+LflvFt0j+iI3gIIy7dwtywED1Iw1S6aMzD3AABVI9bBrAo+hfn
 AClYpk4pT7sXBeIzu9Aa3ua+JDW9HoIYc9MQbf5beV5kSjxbj3p5Zi1jhc15yJchNrTeLq
 Rk4q9DmADxqkrcE8leuYYsBKX2dnxLFrkBy8N+xnAnFRXyDncAui9+I0l72FHc5t8JfinU
 Cy3XQpNl/o18T3eBj3qldh3pYfVzjxYN5R6soDusF8ljKAFg2J0n8qk0B6x246c6hgHufE
 gDIEHAYH67RAwBF1xT+UBs6qkiMNcEyCClUl6EiTDDWKaJYkX7LbkaiT30iTNjs2zJZgii
 V9/2onHybD1ctQelib+MMwa5Y3DaEIQD4bvWT55unHkUKJ5G3VJAJEEuR1nhS23JsCFd4V
 IDqowlxIFi2qP5C9q/RAQ0GDqumvQRoIaEeWsaCpAWsjJf7nrw4xqyVhbtH6kZAocCLkpK
 cG96BmgPciURg2xHPI3Jfh9SJz8ReteYp0HcMnhB7e/dy0OOXxbtMF7tNKKMkiURHSGfXy
 RSoWWwPbiGDo0pqbBFqt2w2hWWr/XHnwvwrJhCQYdWgZDp4BRXirY/SaQ6fspZSqyFLujB
 IHn7gK+3ITd/lrQRQ3L43Y6dJ3ZIwAWcznsZM9iizhB9VPzkxoqCVRvCSdhQTVbVsSA6Y1
 ZGu6Romf/Z4Bdi/DfbUwxfYI0k/XeiGV0C5hwivhrZTdPpglwaLN+10oNNCA989H+bjO92
 qBa+mQekcuU5YetOtnWaNbzz6RvT2cdsKqZIXix2qptb9oE+TMJJpRZX7k4kIvZcOEOkjk
 WNFqrubO5j2HlonoLtwVZUh4IIbHQe7zeABb9GxaHKN0S2uPF/oTDuLGGDF807G8iEhtMN
 NCdT62Z0B5q7rKwGCmokQSeTqjSG1o8QJ3BDgkshrbQKr5c1vsG3jeePK729M+KkdrsoKx
 Hvk2M8/YGwqf1Bcm6ADT2kvOR/7A434vWVx0Y7pne8soGz5Rfb25o08NrP5njzAXIp8NNu
 lWVIaxNQ0dDBeNvZpym7n1+Uh7PMZ9jwiB5j5Nfbq2fxLooqojlhGqdZ+Raqn3klRMCv9D
 ZnjRFGllBlcPao3XXaq7MVu8ydtnXZ1xPhyiirHvaYwogAsRc8Caatm0sqBiAC+D9r3gsk
 JwckeqaAmrUPdQqcxQpa4lPNt4V6oMRmna2Cg7VD1YlJKd5Qfq4IIEXhfaIHlkhxhlKQu1
 riLOdtrnhU98Qu81D09iN8PX+0S6iMFFcFDzo8PcbafB9cXJ0v
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_140241_989029_33FA95D8 
X-CRM114-Status: GOOD (  24.26  )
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series enables hardware video decoding on Apple Silicon M1, M2 and
M3 SoCs. It adds support for all the codecs AVD (Apple Video Decoder)
supports, which is H264, H265, VP9 and AV1 (only on M3+).

The AVD is a bit unique both as a video decoder and an IP block on Apple
Silicon SoCs. Instead of following the normal "a register for each
parameter", AVD is programmed through one single register. This means
the order of the writes are important, but its also important to ensure
we dont write faster than the hardware can process. To solve this, we
use the included Cortex-M3 co-processor. The CM3 accepts unsigned code,
which we take advantage off [1].
The driver prepares the instructions and writes them into segments,
which are submitted to the CM3. The CM3 then programs the hardware and
notifies the AP when the job is done or if an error occurred.

The firmware is still missing a few bits and pieces, but when that's
settled it will be submitted to linux-firmware. Until then it should be
build from source, which can be found on github [1].

The driver implements the V4L2 M2M stateless decoder API. The driver's
framework is based very heavy on rkvdecs driver. It therefore comes as
no suprise that `v4l2-compliance` reports no errors:
Total for avd device /dev/video0: 49, Succeeded: 49, Failed: 0, Warnings: 0

The fluster scores are:
JVT-AVC_V1: 77/135
JVT-FR-EXT: 42/69
VP9-TEST-VECTORS: 216/305
VP9-TEST-VECTORS-HIGH: 1/6
JCT-VC-HEVC_V1: 145/147
AV1-TEST-VECTORS: 238/242

Since not all unsupported H264 streams are rejected, the scores
depend on the reset working, this only works with a patch to the
apple-dart driver so that the IOMMU attach/detach trick works.

All codecs support 4:2:2, 4:2:0, in 10 and 8 bit. By default, AVD
outputs in NV12, NV16, P010 and P210. Support for 4:4:4 and 12 bit
formats has not been added yet.

Internally the AVD uses an Apple specific compressed and tiled format
called Interchange to store reference image data. This is stored after
image data across all codecs. Apple Interchange is used for sharing
buffers with other hardware blocks (GPU, display controller).
The V4L2 pixel formats have been added to help with calculating sizes.

This driver has been tested on most Apple Silicon SoCs in our downstream
tree [2]. Its expected this driver will work on M4, M5, M6 and the Neo,
with firmware already being written for all except the M6 SoCs [3].

The groundwork for this was laid many years ago by Jamie, R and Eileen,
who through a combined effort managed to reverse engineer many core
parts of the AVD block.
This driver would not have been possible without the work done by
Eileen, who wrote initial support for H264, H265, VP9 and excellent
tooling [4], allowing me to reverse engineer AV1 and make the driver
conformant.

[1] https://github.com/sofus13/avd-fw/tree/avd-next-fw
[2] https://github.com/AsahiLinux/linux
[3] https://github.com/AsahiLinux/avd-fw
[4] https://github.com/eiln/avd/tree/main

Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
Changes in v4:
- Mark devices as dma-coherent
- Updated dma handling
- Switched to vb2_dma_sg_memops
- Updated firmware
- Added the APPLE_AX* formats in pixfmt-reserved.rst
- Fix things reported by sashiko
- Pickup Nicolas's R-b
- Link to v3: https://patch.msgid.link/20261020-avd-v3-0-85cbaa2125d8@icloud.com

Changes in v3:
- Align output buffer (fixes 2 hevc tests)
- Renamed interchange formats
- Fix various bitmasks
- Fix minor things reported by sashiko
- Pickup Krzysztof and Neal's R-b
- Link to v2: https://patch.msgid.link/20260926-avd-v2-0-ecebe6a3648e@icloud.com

Changes in v2:
- Patch order
- Fixed dt-bindings by constraining all properties
- Fixed dts, add interrupts, iommus and regs. Drop labels, fix names
- Add Apple Interchange format
- Add more av1 and vp9 validation to v4l2-ctrls
- Validate more codec parameters
- Use the new CM3 firmware (drop avd-hw, drop submission loops)
- Updated cover to reflect changes
- Link to v1: https://patch.msgid.link/20260918-avd-v1-0-49977931f455@icloud.com

To: Sven Peter <sven@kernel.org>
To: Janne Grunau <j@jannau.net>
To: Neal Gompa <neal@gompa.dev>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Sofus Forstreuter <sofus.c@icloud.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org

---
Sofus Forstreuter (17):
      dt-bindings: media: add apple,avd
      media: v4l2: Add P210 pixel format
      media: v4l2: Add Apple interchange pixel formats
      media: v4l2-ctrls: validate AV1 context_update_tile_id
      media: v4l2-ctrls: validate vp9 tile_rows_log2
      media: apple: add avd driver
      media: apple: avd: add h264 support
      media: apple: avd: add vp9 support
      media: apple: avd: add hevc support
      media: apple: avd: add av1 support
      arm64: dts: apple: t8103: add avd nodes
      arm64: dts: apple: t8112: add avd nodes
      arm64: dts: apple: t8122: add avd nodes
      arm64: dts: apple: t600x: add avd nodes
      arm64: dts: apple: t602x: add avd nodes
      arm64: dts: apple: t6030: add avd nodes
      arm64: dts: apple: t6031: add avd nodes

 .../devicetree/bindings/media/apple,avd.yaml       |  127 +
 .../userspace-api/media/v4l/pixfmt-reserved.rst    |   30 +
 .../userspace-api/media/v4l/pixfmt-yuv-planar.rst  |   14 +-
 MAINTAINERS                                        |    2 +
 arch/arm64/boot/dts/apple/t600x-dieX.dtsi          |   33 +
 arch/arm64/boot/dts/apple/t602x-dieX.dtsi          |   33 +
 arch/arm64/boot/dts/apple/t6030.dtsi               |   33 +
 arch/arm64/boot/dts/apple/t6031-dieX.dtsi          |   33 +
 arch/arm64/boot/dts/apple/t8103.dtsi               |   33 +
 arch/arm64/boot/dts/apple/t8112.dtsi               |   33 +
 arch/arm64/boot/dts/apple/t8122.dtsi               |   33 +
 drivers/media/platform/Kconfig                     |    1 +
 drivers/media/platform/Makefile                    |    1 +
 drivers/media/platform/apple/Kconfig               |    5 +
 drivers/media/platform/apple/Makefile              |    3 +
 drivers/media/platform/apple/avd/Kconfig           |   18 +
 drivers/media/platform/apple/avd/Makefile          |    5 +
 .../media/platform/apple/avd/avd-av1-entropymode.c | 4698 ++++++++++++++++++++
 .../media/platform/apple/avd/avd-av1-entropymode.h |  284 ++
 drivers/media/platform/apple/avd/avd-av1.c         | 1432 ++++++
 drivers/media/platform/apple/avd/avd-drv.c         |  881 ++++
 drivers/media/platform/apple/avd/avd-h264.c        |  849 ++++
 drivers/media/platform/apple/avd/avd-hevc.c        | 1327 ++++++
 drivers/media/platform/apple/avd/avd-inst.h        |  215 +
 drivers/media/platform/apple/avd/avd-v4l2.c        | 1031 +++++
 drivers/media/platform/apple/avd/avd-vp9.c         | 1047 +++++
 drivers/media/platform/apple/avd/avd.h             |  280 ++
 drivers/media/v4l2-core/v4l2-common.c              |    8 +
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |   11 +-
 drivers/media/v4l2-core/v4l2-ioctl.c               |    7 +
 include/uapi/linux/v4l2-controls.h                 |    2 +-
 include/uapi/linux/videodev2.h                     |    9 +
 32 files changed, 12514 insertions(+), 4 deletions(-)
---
base-commit: fb8b2c10a588f1384b98280b1c32307da9db4747
change-id: 20260917-avd-7ee5474b468c

Best regards,
--  
Sofus Forstreuter <sofus.c@icloud.com>


