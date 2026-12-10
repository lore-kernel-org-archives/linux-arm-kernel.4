Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283BD606A6B8
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1V1EhBgD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylDdF2BD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=; b=1V1EhBgDxbB+ae7jHcURKITFy0
	b3b+Ykdk74yOooctKLPwhLW0WLxUhKzeCvwLaG32QNZXcHINhgKK6n53CcBtIta3SpUoQVXCa7NNr
	3VpgU3/Uqbp5uzHOFBqWTc8QZ/SCcNiayWXIYdzTCEK3fW6tLmGYrTSuXDhB32uQGLca9XTFb8cvF
	Tcn9PqtKgS6+7li1INHSv+JdZjCt6/Yx9C7Hy+Qty2z2fDBjAWLdtzowjauGGGn17I8Ub0m5MmUZ9
	8E6XgXDmy31PhpkIIYE8lnAWw+cLzhDT6FUcIKGKYlGsOo7rO5wRZgL3yCGX1wwxAAz/k7T05mo2g
	xzIweNqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq0-0000000DUbo-0Nbm;
	Thu, 10 Dec 2026 00:16:44 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRpw-0000000DUZa-2gyU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:42 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-386ab9ab619so2644469eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861800; x=1797466600; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
        b=ylDdF2BDWTFuNqM9tuzkcEDFpCJbduF+5kC+2dP+h7RotvJFjDfHLvh14QC5VkZYWv
         FTsicdnUBovtiqR15abA2EMsDeO3kNs+SozRJXgRyhHSHVLL98BTnHYqgBcpi7qxzGI3
         +3aDeTvXks0Ednbgi3MyBKqzW2CAw9Imycw9CHh95D4457x2A2UV6R9RSVS8enOLS7CL
         KEi+b6kf9J58G8lF9FXFzcGAnhxyHMcfH2LomWVtSRPum7W5pr5vlbiia+o8XycS8bpT
         U+V9ExKhyZslF8WmiQO8ItNGr4LdvUPHcFiUz2rK60nUyRYaMlTGA2tT+9n0Xh8AMRp0
         en9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861800; x=1797466600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAqOx260FCesL2kJThNm6AMYXRJcT7LWBKdBQQ7YdCE=;
        b=nVFL7wQ3ej8sL1dV4M2kxbyuB414891dU71asH9EsBStFDfTvxtOUZPWIHJdBlkeEP
         LI0xqEWF1lvweVh+1OAwsETsqUNNNeNEYgXFCQ4Q3wadOx2fKLhr1zA5t5FqvhZS5srW
         VWUEdTUZaJyXdjt6QEIKiyIjyl29ijUQ27oPNnku9o5Lbw3zw79gJxpkcyLG6zZ+jA5Y
         d+XqiOpb7DleSpSf8Oju+MJrum99vOSzh35IqbIa9SwR4FjrBI/ZMxRg+t+Db86JlG9C
         fiu5YzvSbgS78rvSwI5QUaq+k16yyZsBdfdpMn+dn41BxVN3dFTkg4gpfB1C4qLCH6dc
         TRUA==
X-Forwarded-Encrypted: i=1; AL+hErEmm7/P6guLzYBFHCoM7OZqbIhH3fdYaPJrD2FVOVzNQjuwa+4KXSX9byCydvykF6euB1Z1bm5AJmZtSYmBSIAK@lists.infradead.org
X-Gm-Message-State: AB4q+uGns/ZwTrDJ84nBk4dInFsJ4UqdB60ba3RbgCTYytH+e9z/5IvJ
	dedAbbJqjQ3N08fL0NQ3/MGpXNMlJzSGj2vbSVwe+ZSQ5S141lnQFhZc
X-Gm-Gg: AZFdTZdTEyBnH8gkhKC4O7q9TmFhOkUeosegYTOlvaiY9uYPpD3bjMo1BNQIR7P/Gbs
	DTZtte931pgdZ+9EzOIbFUxdRqkTZshKwxBG/wDSC+1OR+80epOpAMHvACwtwYaxebgc8Gpysi7
	VZQgdZyS4iM7EHmmkMaKFIv3dU6UZXWJyBa+SckO2LoNy8hwZnWvAs14EodqTs1rUeJQH3AOciW
	Ghy+FoqEchzEmOGIbgcVdVuSjKb7fpcl3+52k8iF5FKjlJenIVb1exJbpATw9FTyNT5MzNG/uO4
	finXzyXpuz7fPfS40Mks9yezCpaxty93HBeRYTO8c6AYzcPcTlO9wwsdShi9uYdQ4CdD5hp+kbt
	Mq8T7sfQ5lZHvHkCqWQB4lJbCV93Q1sfP6s3pbIsby4kFcxMMC/eo6qYxIeq2Ukqc+m2rCMpVlq
	Jdcb/BcfBwPUha57SuILg/uMWz+ZI4hr4d4S0lRr/uF4eZhaeVX7YXvltsj40csGq/I0putpchU
	tLU/sZKqNEgtH/92kINkeU+y/Aw102N4UZ9Q4opkm1k7E655TiZysNkfixFbOjkn6X+H7Iz2nV5
	/ggGqc521MKr2PtuH9EdBQNEEBeBgIkEAfNjLjTg8yAINNhhcngiIT30YB5a7OHt4SKs7ynlLPD
	4L8v/Atdkv9rkA0XxPSCnr0aw+t9NHhFPDFPAGlHj8d3XRIUGZZRqtnhiGLSx9GgDQ7P/Xo6zzS
	UTZQ==
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr3489735eec.18.1796861799649;
        Wed, 09 Dec 2026 16:16:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:39 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 0/9] wifi: mt76: mt76x02 fixes
Date: Wed,  9 Dec 2026 16:16:10 -0800
Message-ID: <20261210001619.110708-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161640_993207_CA2340AE 
X-CRM114-Status: GOOD (  11.73  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for mt76x02 (mostly the MT7612U), plus one for the mt76 core tx
scheduling, for mt76-fixes. They are independent of each other.

1-2: bad-FCS frames no longer go through the station's block ack
     reordering, and TKIP MIC failures are reported, with stale hardware
     keys cleared so that they can't cause false MIC failures.
3:   rate control probes stay on the EDCA queue, so they no longer jump
     past the receiver's block ack window (large TCP throughput and
     latency gains with an MT7612U AP).
4:   reset an MT76x2U/MT76x0U whose control requests time out, instead
     of hanging the wiphy.
5-7: off-channel scans no longer stall TX for seconds: skipped txqs
     stay scheduled, mac_stop no longer waits on TX pages, and the
     calibration work leaves the scan channel alone.
8:   a failed resume no longer leaves freed USB queues behind (oops).
9:   the MT7632U ROM patch semaphore is released on every exit, so warm
     reboots no longer break the probe.

Each patch says how it was tested. 4 was only tested with an injected
timeout, 9 is build-tested only, and the mt76x0u and PCIe parts are
untested.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described in it.

Rosen Penev (9):
  wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
  wifi: mt76: mt76x02: report TKIP MIC failures
  wifi: mt76: mt76x02: don't send rate probes ahead of the queued frames
  wifi: mt76: mt76x02u: stop USB register access after bus hang
  wifi: mt76: keep skipped txqs scheduled while off-channel
  wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in
    mac_stop
  wifi: mt76: mt76x2u: don't calibrate the channel being scanned
  wifi: mt76: mt76x2u, mt76x0u: reset the device when resume fails
  wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit

 .../net/wireless/mediatek/mt76/mt76x0/usb.c   | 11 ++++-
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 24 +++++++--
 .../net/wireless/mediatek/mt76/mt76x02_txrx.c |  4 --
 .../net/wireless/mediatek/mt76/mt76x02_usb.h  |  1 +
 .../wireless/mediatek/mt76/mt76x02_usb_core.c | 17 ++++++-
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  5 ++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 49 +++++++++++++++++--
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   | 11 ++++-
 .../wireless/mediatek/mt76/mt76x2/usb_mac.c   | 10 ++--
 .../wireless/mediatek/mt76/mt76x2/usb_mcu.c   |  8 +--
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c   | 12 +++--
 drivers/net/wireless/mediatek/mt76/tx.c       |  9 +++-
 12 files changed, 133 insertions(+), 28 deletions(-)

-- 
2.56.1


