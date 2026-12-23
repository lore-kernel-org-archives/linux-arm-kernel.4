Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C5D606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MAtRAHjV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K48HJGw8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=; b=MAtRAHjVSl5ZHrNZjBy9rFyXzc
	T7411rX3qRhhOhHiBuBGd4NsxB0WMMEzXuC+XLtrRp2w62th7LZIMhMLdWpqMk+YeIC4OZtkAMndh
	zngEfwQyPNIcNLA0XZ3tQX6YFjsAAXyDr8xk/DGT1OFtKLnZ3qyKA6vA1FtQocOkYADpie7U4h/70
	jzq6jQ92EoUJpWqEP0x36mD/YgQx7ggr2dxf7cEysre1+zbNHJ7/AaVavbmYEDYUe46RTV1gNHoAh
	e3RVs3+dGYtB/9knC2CsNeSEOpXKFvu/e6JxpT8oYVxqQPN1gNuh0d1rtFsguxAFfvhq6grozXr8k
	kqz1530Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPF0-0000000Do9Q-1y0R;
	Wed, 23 Dec 2026 16:31:02 +0000
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPEy-0000000Do8f-1DgY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 16:31:01 +0000
Received: by mail-oo1-xc2c.google.com with SMTP id 006d021491bc7-722d0f567c5so1146750eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043459; x=1798648259; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
        b=K48HJGw8A5s2d575sxNwIqUwFOP39Ujy8Tcy1cd9ZvuoBRVwYt0igDKkw5yDfO7f4b
         2z+PscVaqiMiXg2vjSdfgQaCTSllmZHZdzdZ+u3NLHFGTrxUGeM96u1eALgrpu8VxeRD
         Hf2EpO5Iv6o0DSKY0SID/ZQ19UHo0M4wd0F6qQPuteXEZ91daiUjZ0c/P+TTSLWXVtWT
         iNpvtriut5qRKYMpyudNZe+1s+Vg0BdkCpEKjibpWKPJ5HKiQJZ+Mp3MlwxjSU7rn86G
         QCKGTbefQ+JlHjzeHxVAWgt70rrb4X1TrsPjV9xFH47X2d0LpJ8FJmvIe8bEGot0HohQ
         ExAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043459; x=1798648259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
        b=ipDf0BB1Z8UOjFg2UnffXQra3DcNCBjLP+bG/EmazzHH/pYAxcHm4jY8e4Vt2wjnug
         gT1VdtSjTSvf+So9WITYiBIoN8lS59/wAVJodn3dF6WLsu76pifAopN8zIaEjwEICG2t
         7AJt87IYUGd0IiIyvC8Mev2MD+YPufkhrsyi8HQJzhNJXHuU9TAxutCQsB7Jy3AWSjKM
         Exf2gjeHFzflV7H1nP93kfVKyz4XT1vGCheapmkew8KXUV/1AXeavahCTQXheN/VO4BN
         4++xpXEa7SfvbxIZ/vbEf0iAk+gh2UmdtBTiLXx2SK/c31JTn7y3YwIcdjgeEW0Wb01p
         mD8A==
X-Forwarded-Encrypted: i=1; AL+hErH8fun1v6Nec5LKmYRhTlDs6JeA+Wtgvsj6yw4MmKk+EHj3ky12yp96cV10v1laBfFJ09pQLmafqQxg0P6gAwCc@lists.infradead.org
X-Gm-Message-State: AB4q+uE8BvhL7WIrtFVIEsm14JX76/wr7CRVfZ+dlDDitZFD3f/x13OI
	XIXDHXObW4D5roQFj5iATj3jbNhYGJVi4HSD2FboIFMo3SZ2rClNBFzw
X-Gm-Gg: AZFdTZfiYv5NGIx3rku7qMRJd7ok+1YMEXBJYnqSDndA+fGvuiUdd3eSqSBKBPAfu0e
	WE5VnuDq5Kd6TZw+/etQ/9vhURxF6m+4MBvf5seBci10Ggs6rrkaYoEQyKmoHAvXFmBZ6sPETlE
	unnV6fHbtgaKKbN9PcLRjL5//DvbcfTubyrxYj21I/uSdzAuuKEOj7CJtYgkA8LuXM0/8yBuLlu
	4RH/uZ3f9OisCz4PijcgaeflvDl3s35AcyMOl6Isq+j1E6CMe4DRFEqfCaGSeGtIs0V3z6+z2l/
	5fCB9NhS/u/ds9xJbrOtOKU24wK7wa7Rfihz/t9hid6N54qq40oREzg7oqDzLqgoRPelFv7iug1
	pjBGYZYW+mU7Hjoq2YIM7vTJVdVZejyhDnAkjR7Lja7JoJOL3jiiI5js/KKnu7JxljvTH95Z+eW
	UR9atk9ALMbSHdTcOiT5vgwaAC0Nar/I+eVAJ0VL2B1ckP7xnVuDY3hRb8l9fMT9RfgsWcw/BHT
	Dr/KaUphVTIp+K20VqL2Yxd9u5Jw0At9jq0vazXRSuCx2QPlY9Mrm45l1DxSGxD5bISqAmiJueL
	fdios0vjvJHlRKiKR/rsBRpsOhqKKjUFtAP6plkgGhESfbhDU6yDMd4h9biyexP6GG9tLldyX7W
	Eyhb3eOQWrZYZ8/jb/6TFjAMWD5YdiN1r9lERjkk=
X-Received: by 2002:a4a:ee0a:0:b0:71c:8173:62a2 with SMTP id 006d021491bc7-73abcd629camr4284977eaf.1.1798043458807;
        Wed, 23 Dec 2026 08:30:58 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm7801851eaf.8.2026.12.23.08.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:30:58 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	Javier Tia <floss@jetm.me>,
	Leon Yen <leon.yen@mediatek.com>,
	Hao Zhang <hao.zhang@mediatek.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Nelson Yu <nelson.yu@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Rong Yan <rong.yan@mediatek.com>,
	Quan Zhou <quan.zhou@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [RFC PATCH mt76] wifi: mt76: mt7925: add max MPDU len to the EHT capabilities
Date: Wed, 23 Dec 2026 16:30:29 +0000
Message-ID: <20261223163029.3460773-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_083100_337910_5714D2DC 
X-CRM114-Status: GOOD (  13.51  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7925_init_eht_caps() does not fill the Maximum MPDU Length subfield of
the EHT MAC capabilities, so the device advertises the default of 3895
bytes there, while it advertises 11454 bytes in its VHT and HE 6 GHz
capabilities. On 2.4 GHz, where the EHT subfield is the one that counts,
a mac80211 peer then limits the A-MSDUs it sends to this device to 3895
bytes.

Advertise 11454 in the EHT MAC capabilities as well. mt7996 has done so
since commit 1816ad9381e0 ("wifi: mt76: mt7996: add max mpdu len
capability").

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Not tested on hardware: this assumes that the device can receive MPDUs
of that size on 2.4 GHz as it does on 5 GHz and 6 GHz. In QEMU, a
mac80211_hwsim AP that is given these capabilities for a new station
limits A-MSDUs to it to 3895 bytes without this patch and to 11454
bytes with it.

Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

RFC because I have no mt7925 to test with. Can someone who has one
confirm that it receives MPDUs of 11454 bytes on 2.4 GHz?

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 8d591f265260..29ea538c07ef 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -177,7 +177,9 @@ mt7925_init_eht_caps(struct mt792x_phy *phy, enum nl80211_band band,
 
 	eht_cap_elem->mac_cap_info[0] =
 		IEEE80211_EHT_MAC_CAP0_EPCS_PRIO_ACCESS |
-		IEEE80211_EHT_MAC_CAP0_OM_CONTROL;
+		IEEE80211_EHT_MAC_CAP0_OM_CONTROL |
+		u8_encode_bits(IEEE80211_EHT_MAC_CAP0_MAX_MPDU_LEN_11454,
+			       IEEE80211_EHT_MAC_CAP0_MAX_MPDU_LEN_MASK);
 
 	eht_cap_elem->phy_cap_info[0] =
 		IEEE80211_EHT_PHY_CAP0_NDP_4_EHT_LFT_32_GI |

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


